class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.references :brand, null: false, foreign_key: true
      t.string :name, null: false
      t.string :sku, null: false
      t.integer :price_cents, null: false
      t.decimal :alcohol_by_volume, precision: 5, scale: 2, default: 0.0
      t.integer :stock_quantity, null: false, default: 0

      t.timestamps
    end

    add_index :products, :stock_quantity
    add_index :products, :sku, unique: true
  end
end
