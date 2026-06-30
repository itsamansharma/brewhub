module Api
    module V1
        class OrdersController < Api::V1::BaseController
            def create
                order = @current_user.orders.build(order_params)
                if order.save
                    render json: order, status: :created
                else
                    render json: { errors: order.errors.full_messages }, status: :unprocessable_entity
                end

            end

            private
            def order_params
                params.require(:order).permit(:status, :total_cents, order_items_attributes: [:product_id, :quantity, :unit_price_cents])
            end
        end
    end
end