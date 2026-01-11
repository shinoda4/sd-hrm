class BankCardsController < ApplicationController

  before_action :set_employee
  before_action :set_bank_card, only: [:edit, :update, :destroy]

  def new
    @bank_card = @employee.bank_cards.build
  end

  def create
    @bank_card = @employee.bank_cards.build(bank_card_params)
    if @bank_card.save
      redirect_to employee_path(@employee), notice: "银行卡添加成功"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    # set_bank_card 已经帮我们找到了 @bank_card
  end

  def update
    if @bank_card.update(bank_card_params)
      redirect_to employee_path(@employee), notice: "银行卡信息更新成功"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @bank_card.destroy
    redirect_to employee_path(@employee), notice: "银行卡已删除"
  end

  private

  def set_employee
    @employee = Employee.find(params[:employee_id])
  end

  def set_bank_card
    @bank_card = @employee.bank_cards.find(params[:id])
  end

  def bank_card_params
    params.require(:bank_card).permit(:bank_name, :card_number, :branch_name)
  end
end
