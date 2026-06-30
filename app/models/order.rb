class Order < ApplicationRecord
  belongs_to :user
  
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items

  enum :status, { pending: 0, completed: 1, confirmed: 2, shipped: 3, cancelled: 4}

  validates :total_cents, presence: true, numericality: { greater_than_or_equal_to: 0 }

  #need to add low stock alert also

end
