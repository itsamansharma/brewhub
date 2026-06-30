class Product < ApplicationRecord
  belongs_to :brand
  has_many :order_items, dependent: :destroy


  validates :name, presence: true
  validates :sku, presence: true, uniqueness: true
  validates :price_cents, presence: true, numericality: { greater_than: 0 }
  validates :alcohol_by_volume, numericality: { greater_than_or_equal_to: 0 } ,allow_nil: true

  scope :in_stock, -> { where("stock_quantity > 0") }

  private

  def clear_product_cache
    Rails.cache.delete_matches("products*")
  end
end
