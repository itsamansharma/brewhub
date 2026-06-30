module Api
    module V1
        class ProductsController < Api::V1::BaseController
            
            def index
                products = Rails.cache.fetch('products', expires_in: 10.minutes) do
                    Product.includes(:brand).map do |product|
                        {
                            id: product.id,
                            name: product.name,
                            sku: product.sku,
                            price_cents: product.price_cents,
                            alcohol_by_volume: product.alcohol_by_volume,
                            stock_quantity: product.stock_quantity,
                            brand: {
                                id: product.brand.id,
                                name: product.brand.name,
                                country_of_origin: product.brand.country_of_origin,
                                category: product.brand.category
                            }
                        }
                    end
                end
                render json: products, status: :ok
            end
        end
    end
end
