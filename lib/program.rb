require './lib/gem_api'
require './lib/program_res'
class Program

    def initialize
        @api = GemAPI.new
    end

    def execute(arguments)
        
        if(arguments[0] == "show")
            data = @api.get_gem(arguments[1])
            exit_code=0
            ProgramResult.new(exit_code,data.name,data.info)
        else
            exit_code = 1
            ProgramResult.new(exit_code)
        end
        
    end
end