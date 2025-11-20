class AddPerformanceFieldsToPortfolios < ActiveRecord::Migration[7.1]
  def change
    add_column :portfolios, :value_30_days_ago, :decimal, precision: 15, scale: 2
    add_column :portfolios, :current_value,     :decimal, precision: 15, scale: 2
  end
end
