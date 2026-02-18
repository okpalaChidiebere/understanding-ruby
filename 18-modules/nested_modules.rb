# project_root/
# ├── file_management/
# │   ├── csv/
# │   │   └── reader.rb
# │   └── excel/
# │       └── reader.rb
# └── nested.rb


# module FileManagement
#   # file_management/csv/reader.rb
#   module CSV
#     class Reader
#       # Class that deals with reading CSV files
#     end
#   end

#   # file_management/excel/reader.rb
#   module Excel
#     class Reader
#       # Class that deals with reading Excel files
#     end
#   end

# end

require './file_management/csv/reader'
require './file_management/excel/reader'

# if we were using rails
# require_relative 'file_management/csv/reader'
# require_relative 'file_management/excel/reader'



p FileManagement::CSV::Reader.new # Module::SubModule::ClassName like the folder structure
p FileManagement::Excel::Reader.new
p FileManagement.constants.sort # prints => [:CSV, :Excel] ;list all the class functionalities defined under the module. This can be useful