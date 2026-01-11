class PositionsController < ApplicationController

  before_action :authenticate_user!
  before_action :set_position, only: %i[show edit update destroy]

  def index
    @positions = Position.all
  end

  def show

  end

  def new
    @position = Position.new
  end

  def create
    @position = Position.new(position_params)

    if @position.save
      redirect_to position_url(@position), notice: "职位创建成功"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit

  end

  def update
    if @position.update(position_params)
      redirect_to position_url(@position), notice: "职位更新成功"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy

    if @position.employee.any?
      redirect_to positions_url, alert: "无法删除，该职位下仍有员工"
    else
      @position.destroy
      redirect_to positions_url, notice: "职位已删除"
    end
  end

  private

  def set_position
    @position = Position.find(params[:id])
  end

  def position_params
    params.require(:position).permit(:name, :description, :role)
  end
end
