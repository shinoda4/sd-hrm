class EmployeePolicy < ApplicationPolicy
  # NOTE: Up to Pundit v2.3.1, the inheritance was declared as
  # `Scope < Scope` rather than `Scope < ApplicationPolicy::Scope`.
  # In most cases the behavior will be identical, but if updating existing
  # code, beware of possible changes to the ancestors:
  # https://gist.github.com/Burgestrand/4b4bc22f31c8a95c425fc0e30d7ef1f5

  class Scope < ApplicationPolicy::Scope
    # NOTE: Be explicit about which records you allow access to!
    # def resolve
    #   scope.all
    # end
    def resolve
      if user.admin? || user.hr?
        # 管理员和 HR 可以看到所有员工
        scope.all
      elsif user.manager?
        # 部门经理可以看到同部门的员工 (假设 user.employee 存在)
        if user.employee&.department_id
          scope.where(department_id: user.employee.department_id)
        else
          scope.none
        end
      else
        # 普通员工在列表页什么都看不到，或者只能看到自己
        scope.where(id: user.employee&.id)
        # scope.none
      end
    end
  end

  def index?
    user.admin? || user.manager? || user.employee?
  end
end
