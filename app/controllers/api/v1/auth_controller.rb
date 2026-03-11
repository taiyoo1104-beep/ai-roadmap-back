class Api::V1::AuthController < ApplicationController
  def login
    user = User.find_by(email: params[:email])

    # 今回はテスト用。本来は User.find_by(email: email) などでDBから探します
    if user && user.authenticate(params[:password])
      render json: { 
        status: 'success', 
        user: { name: user.name, email: user.email } 
      }, status: :ok
    else
      render json: { 
        status: 'error', 
        message: '認証に失敗しました' 
      }, status: :unauthorized
    end
  end
end