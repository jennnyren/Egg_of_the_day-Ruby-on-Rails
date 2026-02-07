# app/controllers/eggs_controller.rb
class EggsController < ApplicationController
  def index
    @egg = daily_egg
  end

  def new
    @egg = Egg.new
  end

  def create
    @egg = Egg.new(egg_params)
    if @egg.save
      redirect_to root_path, notice: 'Egg added successfully!'
    else
      render :new
    end
  end

  private

  def daily_egg
    return nil if Egg.count.zero?
    
    today = Date.today.strftime("%Y%m%d").to_i
    egg_index = today % Egg.count
    Egg.offset(egg_index).first
  end

  def egg_params
    params.require(:egg).permit(:species, :image_url)
  end
end