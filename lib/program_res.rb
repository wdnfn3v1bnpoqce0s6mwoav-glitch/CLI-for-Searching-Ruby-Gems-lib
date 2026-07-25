class ProgramResult
  attr_reader :name, :info, :exit_code

  def initialize(exit_code,gem_name="", gem_info="")
    @name = gem_name
    @exit_code = exit_code
    @info = gem_info
  end
end