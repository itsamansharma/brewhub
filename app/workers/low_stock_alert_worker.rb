class LowStockAlertWorker
  include Sidekiq::Worker
  sidekiq_options queue: :default, retry: 5

  def perform(order_id)
    order = Order.includes(:products).find(id: order_id)

    return unless order

    order.products.each do |product|
        if product.stock_quantity < 10
            # Send low stock alert email to admin
            Rails.logger.info "Low stock alert for product: #{product.name} (SKU: #{product.sku})"
        end
  end
end