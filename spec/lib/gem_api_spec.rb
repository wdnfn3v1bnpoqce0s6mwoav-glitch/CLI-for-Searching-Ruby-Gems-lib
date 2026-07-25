
require './lib/gem_api.rb'

RSpec.describe 'Gem_API' do
    describe 'show' do

        it 'returns 0' do
            expect(GemAPI.new.test).to eq(0)
        end

        it 'returns gem.name' do
            expect(GemAPI.new.get_gem('ice_cube').name).to eq("ice_cube")
        end

        it 'returns gem.info' do
            expect(GemAPI.new.get_gem('ice_cube').info).to eq("ice_cube is a recurring date library for Ruby.  It allows for quick, programatic expansion of recurring date rules.")
        end

        it 'gem not found' do
            expect(GemAPI.new.get_gem('ice_cubessssss').info).to eq("This rubygem could not be found.")
        end

    end

end