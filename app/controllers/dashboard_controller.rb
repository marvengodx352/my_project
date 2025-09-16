class DashboardController < ApplicationController
  before_action :authenticate_user!
  def show
    @user = current_user
    @events = @user.events.order(created_at: :desc)
  end
end
