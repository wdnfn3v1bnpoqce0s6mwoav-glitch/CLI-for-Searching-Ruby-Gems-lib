require './lib/program'

RSpec.describe 'Program' do
    describe 'execute' do
        
        it 'exit code' do
            result = Program.new.execute(["show","ice_cube"])
            expect(result.exit_code).to eq(0)
        end
        it 'gem name' do
            result = Program.new.execute(["show","ice_cube"])

        expect(result.name).to eq("ice_cube")
        end

        it 'gem info' do
            result = Program.new.execute(["show","ice_cube"])
        expect(result.info).to eq("ice_cube is a recurring date library for Ruby.  It allows for quick, programatic expansion of recurring date rules.")
        end

        it 'exit code for search' do
            result = Program.new.execute(["search","ice_cube"])
            expect(result.exit_code).not_to eq(0)
        end
    end
end