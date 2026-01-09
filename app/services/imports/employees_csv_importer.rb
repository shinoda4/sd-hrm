
require "csv"

module Imports
  class EmployeesCsvImporter
    def initialize(file)
      @file = file
    end

    def call
      ActiveRecord::Base.transaction do
        CSV.foreach(@file.path, headers: true) do |row|
          puts row
          Employee.create!(
            full_name: row["姓名"]
          )
        end
      end
    end
  end
end
