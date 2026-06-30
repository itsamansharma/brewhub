class Order < ApplicationRecord
  belongs_to :user
  
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items

  enum :status, { pending: 0, completed: 1, confirmed: 2, shipped: 3, cancelled: 4}

  validates :total_cents, presence: true, numericality: { greater_than_or_equal_to: 0 }

  after_commit :low_stock_alert, on: [:create, :update]

  #need to add low stock alert also

  private

  def low_stock_alert
    LowStockAlertJob.perform_later(self.id) if order_items.any? { |item| item.product.stock_quantity < 5 }
  end

end
