module Api
    module V1
        class BrandsController < Api::V1::BaseController
            skip_before_action :authorize_request, only: [:index, :show]

            def index
                brands = Brand.all
                render json: brands, status: :ok
            end