class Queens
	attr_reader :white, :black

	def initialize(white:, black: [0,0])
		raise ArgumentError unless valid_square?(white)
		raise ArgumentError unless valid_square?(black)
		raise ArgumentError if white == black
		@white = white
		@black = black
	end

	def attack?
		same_row? || same_col? || same_diag?
	end

	private
	def valid_square?(sq)
		sq[0].between?(0,7) && sq[1].between?(0,7)
	end

	def same_row?
		@white[0] == @black[0]
	end

	def same_col?
		@white[1] == @black[1]
	end

	def same_diag?
		(@black[0] - @white[0]).abs == (@black[1] - @white[1]).abs
	end
end