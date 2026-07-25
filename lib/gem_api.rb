require "faraday"
require './lib/gemData'

class GemAPI

def test
    0
end

def get_gem(gem_name)
    response = Faraday.get("https://rubygems.org/api/v1/gems/#{gem_name}.json")

    # puts response.body

    data = JSON.parse(response.body)

    Gems.new(data['name'],data['info'])
end
end