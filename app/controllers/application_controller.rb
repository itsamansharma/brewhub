class ApplicationController < ActionController::API

    before_action :authenticate_request

    
    
    private

    def authorize_request
        header = request.headers['Authorization']
        token = header.split(' ').last if header.present?

        return render_authentication_error('Missing token') unless token

        decoded_token = JsonWebToken.decode(token)

        @current_user = User.find(decoded[:user_id])
        rescue JWT::DecodeError, ActiveRecord::RecordNotFound
            render_authentication_error('Invalid token')
        end
    end

    def current_user
        @current_user
    end

    def render_unauthorized
        render json: { error: 'Unauthorized' }, status: :unauthorized
    end

end
