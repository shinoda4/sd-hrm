class EmployeesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_employee, only: %i[ show edit update destroy ]

  include Pundit::Authorization
  # GET /employees
  def index
    authorize Employee
    @employees = policy_scope(Employee).includes(:department, :user).order(id: :desc).page params[:page]

    if params[:query].present?
      query = "%#{params[:query]}%"
      @employees = @employees.where(
        "first_name ILIKE ? OR last_name ILIKE ? OR email ILIKE ?",
        query, query, query
      )
    end

    @employees = @employees.order(id: :desc)

    # 如果使用了 Pundit，请取消下面的注释
    # @employees = policy_scope(@employees)
  end

  def show
    # authorize @employee
  end

  def new
    @employee = Employee.new
    # authorize @employee
  end

  def edit
    # authorize @employee
  end

  def create
    @employee = Employee.new(employee_params)
    # authorize @employee

    if @employee.save
      redirect_to employee_url(@employee), notice: "员工档案已创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    # authorize @employee

    if @employee.update(employee_params)
      redirect_to employee_url(@employee), notice: "员工信息更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    # authorize @employee

    @employee.destroy
    redirect_to employees_url, notice: "员工档案已删除。"
  end

  def import
    Imports::EmployeesCsvImporter.new(params[:file]).call
    redirect_to employees_path, notice: "CSV 导入成功"
  rescue => e
    redirect_to employees_path, alert: "导入失败：#{e.message}"
  end

  def new_import

  end

  def bulk_delete
    @ids = params[:ids]
    Employee.where(id: @ids).destroy_all

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to employees_path, notice: "批量删除成功" }
    end
  end

  def profile
    if current_user.employee
      @employee = current_user.employee
    else
      @employee = Employee.new
    end
  end

  def save_profile
    @employee = current_user.employee || current_user.build_employee
    if @employee.update(employee_params)
      redirect_to profile_path, notice: "资料已成功保存"
    else
      render :profile, status: :unprocessable_entity
    end
  end

  private

  def set_employee
    @employee = Employee.find(params[:id])
  end

  def employee_params
    params.require(:employee).permit(
      :first_name,
      :last_name,
      :email,
      :department_id,
      :position_id,
      :full_name
    )
  end
end
