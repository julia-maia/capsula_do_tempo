class CapsulesController < ApplicationController
  before_action :authenticate_user!

  def index
    @capsules = Capsule.where(recipient: current_user)
  end

  def new
    @capsule = Capsule.new
  end

  def create
    @capsule = Capsule.new(capsule_params)
    @capsule.sender = current_user

    if @capsule.save
      redirect_to capsules_path, notice: "Cápsula enviada com sucesso!"
    else
      render :new
    end
  end

  private

  def capsule_params
    params.require(:capsule).permit(:recipient_id, :content, :open_at)
  end
end