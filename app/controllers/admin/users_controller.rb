class Admin::UsersController < ApplicationController
  before_action :require_admin
  before_action :set_user, only: [ :show, :edit, :update, :destroy, :send_reset_password ]

  def index
    @users = User.all
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    @user.password = SecureRandom.hex(10) # Génère un mot de passe temporaire

    if @user.save
      # Envoie l'email de bienvenue avec instructions de réinitialisation
      PasswordsMailer.welcome(@user).deliver_later
      redirect_to admin_users_path, notice: "User was successfully created and welcome email sent."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def send_reset_password
    PasswordsMailer.reset(@user).deliver_later
    redirect_to admin_users_path, notice: "Password reset instructions sent to #{@user.email_address}"
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:email_address)
  end

  def require_admin
    unless Current.user&.admin?
      redirect_to root_path, alert: "You are not authorized to access this area."
    end
  end
end
