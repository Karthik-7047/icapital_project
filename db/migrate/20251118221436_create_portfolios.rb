class CreatePortfolios < ActiveRecord::Migration[7.1]
  def change
    create_table :portfolios do |t|
      t.references :investor, null: false, foreign_key: true
      t.decimal :amount_invested, precision: 15, scale: 2

      t.timestamps
    end
  end
end
