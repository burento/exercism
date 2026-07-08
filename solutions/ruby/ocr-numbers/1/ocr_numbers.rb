require "set"

module OcrNumbers
	# ' _     _  _     _  _  _  _  _ '
    # '| |  | _| _||_||_ |_   ||_||_|'
    # '|_|  ||_  _|  | _||_|  ||_| _|'
    # '                              '
    LINES = { 1 => {' _ ' => Set[0,2,3,5,6,7,8,9], '   ' => Set[1,4] },
			  2 => {'| |' => Set[0]			  	 , '  |' => Set[1,7]  , ' _|' => Set[2,3], '|_|' => Set[4,8,9] , '|_ ' => Set[5,6] },
			  3 => {'|_|' => Set[0,6,8]		  	 , '  |' => Set[1,4,7], '|_ ' => Set[2]	 , ' _|' => Set[3,5,9]},
			  4 => {'   ' => Set[0,1,2,3,4,5,6,7,8,9]}}.freeze


	def self.convert(input)
		input = input.split(/\n/)
		raise ArgumentError unless input.length % 4 == 0
		raise ArgumentError unless input.map { _1.length % 3 }.all? { _1 == 0 }
		raise ArgumentError unless input.map(&:length).uniq.length == 1
		
		plength = input[0].length
		lines = input.length / 4
		len = (plength / 3) * (lines)
		chars = Array.new(len) { (0..9).to_set }

		input.each_with_index do |line, y|
			row = (y % 4) + 1
			(line.length/3).times do |factor|
				pix_iter = factor * 3
				chr_id = ((y/4)*(plength/3)) + factor
				pixels = line[pix_iter..pix_iter+2]
				if LINES[row].key? pixels
					chars[chr_id] &= LINES[row][pixels]
				else
					chars[chr_id] = Set.new
				end
			end
		end
		out = chars.map { |ch| ch.length == 1 ? ch.first : "?" }.join

		if lines > 1
			out = out.chars.each_slice(plength/3).map(&:join).join(",")
		end
		out
	end
end