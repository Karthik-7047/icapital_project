# app/services/investors/performance_30d_service.rb
module Investors
  class Performance30dService
    def initialize(investor_id:)
      @investor_id = investor_id
    end

    def call
      investor   = Investor.includes(:portfolios).find(@investor_id)
      portfolios = investor.portfolios

      portfolio_performances = portfolios.map do |portfolio|
        perf = calculate_performance(portfolio.value_30_days_ago, portfolio.current_value)

        {
          portfolio_id:        portfolio.id,
          value_30_days_ago:   portfolio.value_30_days_ago,
          current_value:       portfolio.current_value,
          performance_30d:     perf,                    # e.g. 0.10
          performance_30d_pct: "#{(perf * 100).round(2)}%" # e.g. "10.0%"
        }
      end

      total_past    = portfolios.sum(:value_30_days_ago)
      total_current = portfolios.sum(:current_value)
      overall_perf  = calculate_performance(total_past, total_current)

      # reuse your existing risk service 💪
      risk_result = Investors::CalculateRiskService.new(investor_id: @investor_id).call

      {
        investor_id:        investor.id,
        investor_name:      investor.name,
        total_value_30d_ago: total_past,
        total_current_value: total_current,
        overall_performance_30d: overall_perf,
        overall_performance_30d_pct: "#{(overall_perf * 100).round(2)}%",
        risk_score:   risk_result[:risk_score],
        risk_level:   risk_result[:risk_level],
        portfolios:   portfolio_performances,
        status:       "success"
      }
    rescue ActiveRecord::RecordNotFound
      {
        error:  "Investor not found",
        status: "not_found"
      }
    end

    private

    def calculate_performance(past_value, current_value)
      return 0.0 if past_value.nil? || current_value.nil?
      return 0.0 if past_value.to_f == 0.0

      ((current_value.to_f - past_value.to_f) / past_value.to_f).round(4)
    end
  end
end
