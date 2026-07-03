module Diamond
	def self.make_diamond(letter)
		letters = ('A'..letter).to_a
		diamond = letters.map.with_index { |i, j| i.ljust(j + 1).rjust(letters.count) }
                .map { |i| "#{i}#{i[0, letters.count - 1].reverse}\n" }
		diamond.append(diamond[0, letters.count - 1].reverse).join
	end
	# def self.make_diamond(ch)
	# 	ab = "A".bytes[0]
	# 	width = ((ch.bytes[0] - ab + 1) * 2) - 1
	# 	diamond = ("A"..ch).to_a.map do |ltr|
	# 		mid = (ltr == "A" ? 0 : (((ltr.bytes[0] - ab)*2)-1) ) 
	# 		side = (width - (ltr == "A" ? 1 : 2) - mid)/2
	# 		("\s"*side) + (ltr == "A" ? "A" : (ltr + "\s"*mid + ltr)) + ("\s"*side) + "\n"
	# 	end
	# 	unless ch == "A"
	# 		diamond += diamond.reverse[1..]
	# 	end
	# 	diamond.join
	# end
end