class InvestorsController < ApplicationController
  def calculate_risk
    result = Investors::CalculateRiskService.new(investor_id: params[:id]).call

    if result[:status] == "not_found"
      render json: result, status: :not_found
    else
      render json: result, status: :ok
    end
  end

  def summary
    result = Investors::InvestorSummaryService.new(investor_id: params[:id]).call

    if result[:status] == "not_found"
      render json: result, status: :not_found
    else
      render json: result, status: :ok
    end
  end

  def performance_30d
    result = Investors::Performance30dService.new(investor_id: params[:id]).call

    if result[:status] == "not_found"
      render json: result, status: :not_found
    else
      render json: result, status: :ok
    end
  end
end
