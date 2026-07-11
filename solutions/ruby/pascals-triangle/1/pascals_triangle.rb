class Triangle
	attr_reader :rows
	
	def initialize(length)
		@rows = []
		length.times do
			@rows << next_row
		end
	end

	private
	def next_row
		return [1] if @rows.empty?
		[1] + @rows.last.each_cons(2).map { |a, b| a + b } + [1]
	end		
end
