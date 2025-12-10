class AuthController < ApplicationController
  def create
    user = User.find_by(email: params[:email])

    if user && user.authenticate(params[:password])
      # If you aren't using JWT yet, just return the user for now:
      render json: { message: "Login successful", user: user }
    else
      render json: { error: "Invalid email or password" }, status: :unauthorized
    end
  end
end
