
require './lib/gem_api'
require './lib/program'

# if ARGF.argv[0] == "show"
#     puts api.get_gem(ARGF.argv[1]).name
#     puts api.get_gem(ARGF.argv[1]).info
# end

result = Program.new.execute(ARGV)

puts result.name
puts result.info
puts result.exit_code

exit result.exit_code
