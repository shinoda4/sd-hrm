class DepartmentsController < ApplicationController
  before_action :authenticate_user! # 确保用户已登录
  before_action :set_department, only: %i[ show edit update destroy ]

  # GET /departments
  def index
    # 使用 includes(:parent) 避免 N+1 查询问题
    # 如果不加这句，并在 View 里调用 department.parent.name，Rails 会对每个部门都查一次数据库
    @departments = Department.includes(:parent).all

    # 如果你使用了 Pundit，可以使用 policy_scope
    # @departments = policy_scope(Department).includes(:parent)
  end

  # GET /departments/1
  def show
    # @department 已经在 before_action 中设置
    # 这里我们可能需要加载该部门下的员工，或者子部门
    # @employees = @department.employees
  end

  # GET /departments/new
  def new
    @department = Department.new
    # authorize @department # Pundit
  end

  # GET /departments/1/edit
  def edit
    # authorize @department # Pundit
  end

  # POST /departments
  def create
    @department = Department.new(department_params)
    # authorize @department # Pundit

    if @department.save
      redirect_to department_url(@department), notice: "部门创建成功。"
    else
      # Rails 7 必须加 status: :unprocessable_entity，否则表单错误信息不会显示
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /departments/1
  def update
    # authorize @department # Pundit

    if @department.update(department_params)
      redirect_to department_url(@department), notice: "部门更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /departments/1
  def destroy
    # authorize @department # Pundit

    if @department.employees.any? || @department.children.any?
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.update("flash", partial: "layouts/flash", locals: { flash: { alert: "无法删除：该部门下仍有员工或子部门。" } }) }
        format.html { redirect_to department_path(@department), alert: "无法删除：该部门下仍有员工或子部门。" }
      end

    else
      @department.destroy
      redirect_to departments_url, notice: "部门已删除。"
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_department
    @department = Department.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def department_params
    # 重点：必须允许 parent_id 参数，否则无法设置上级部门
    params.require(:department).permit(:name, :description, :parent_id)
  end
end