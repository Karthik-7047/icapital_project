# app/services/investors/calculate_risk_service.rb
module Investors
  class CalculateRiskService
    def initialize(investor_id:)
      @investor_id = investor_id
    end

    def call
      investor   = Investor.includes(:portfolios).find(@investor_id)
      portfolios = investor.portfolios

      portfolio_count = portfolios.count
      total_invested  = portfolios.sum(:amount_invested)

      risk_score = calculate_risk_score(portfolio_count, total_invested, portfolios)
      risk_level = classify_risk_level(risk_score)

      {
        investor_id:      investor.id,
        investor_name:    investor.name,
        portfolio_count:  portfolio_count,
        total_invested:   total_invested,
        risk_score:       risk_score,
        risk_level:       risk_level,
        status:           "success"
      }
    rescue ActiveRecord::RecordNotFound
      {
        error:  "Investor not found",
        status: "not_found"
      }
    end

    private

    def calculate_risk_score(portfolio_count, total_invested, portfolios)
      return 0.0 if portfolio_count.zero? || total_invested.zero?

      largest_position = portfolios.maximum(:amount_invested) || 0
      concentration    = largest_position.to_f / total_invested

      diversification_factor =
        if portfolio_count >= 8
          0.4   # well diversified
        elsif portfolio_count >= 4
          0.7   # somewhat diversified
        else
          1.0   # concentrated
        end

      (concentration * diversification_factor).round(2)
    end

    def classify_risk_level(score)
      case score
      when 0.0..0.33
        "low"
      when 0.34..0.66
        "medium"
      else
        "high"
      end
    end
  end
end
