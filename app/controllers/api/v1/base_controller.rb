module Api
    module V1
        class BaseController < ApplicationController
            before_action :authorize_request

            private

            def authorize_request
                header = request.headers['Authorization']
                token = header.split(' ').last if header.present?

                return render_authentication_error('Missing token') unless token

                decoded_token = JsonWebToken.decode(token)

                @current_user = User.find(decoded_token[:user_id])
            rescue JWT::DecodeError, ActiveRecord::RecordNotFound
                render_authentication_error('Invalid token')
            end

       
        end

    end
end