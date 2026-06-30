class Brand < ApplicationRecord
    has_many :products, dependent: :destroy

    enum :category, { beer: 0, wine: 1, spirits: 2, soft_drinks: 3 }, default: :beer

    validates :name, presence: true, uniqueness: true
    validates :country_of_origin, presence: true
    validates :category, presence: true
end
