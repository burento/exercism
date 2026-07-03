class Say
	attr_reader :value

	NUM_WORDS = {
		10**9 => "billion",
		10**6 => "million",
		 1000 => "thousand",
		  100 => "hundred",
		   90 => "ninety",
		   80 => "eighty",
		   70 => "seventy",
		   60 => "sixty",
		   50 => "fifty",
		   40 => "forty",
		   30 => "thirty",
		   20 => "twenty",
		   19 => "nineteen",
		   18 => "eighteen",
		   17 => "seventeen", 
		   16 => "sixteen",
		   15 => "fifteen",
		   14 => "fourteen",
		   13 => "thirteen",              
		   12 => "twelve",
		   11 => "eleven",
		   10 => "ten",
			9 => "nine",
			8 => "eight",
			7 => "seven",
			6 => "six",
			5 => "five",
			4 => "four",
			3 => "three",
			2 => "two",
			1 => "one"
    }

	def initialize(value)
		@value = value
	end

	def in_english
		raise ArgumentError if @value.negative? or @value >= (10**12)
		@value == 0 ? "zero" : eval_num(@value).strip
	end

	def eval_num(int)
		str = ""
		NUM_WORDS.each do |num, name|
			if int == 0
				return str
			elsif int.to_s.length == 1 and int/num > 0
				return str + "#{name}"
			elsif int < 100 and int/num > 0
				return str + "#{name}" if int % num == 0
				return str + "#{name}-" + eval_num(int % num)
			elsif int/num > 0
				return str + eval_num(int/num) + " #{name} " + eval_num(int % num)
			end
		end
	end
end