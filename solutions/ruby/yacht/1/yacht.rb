class Yacht
	def initialize(dice, category)
		@dice = dice
		@category = category
	end

	def score
		counts = @dice.tally
		fours = counts.key(4) || counts.key(5)
		
		case @category.to_sym
		when :yacht  	        then @dice.uniq.length == 1 ? 50  : 0
		when :ones    	        then dsums(1)
		when :twos   	   	    then dsums(2)
		when :threes 	   	    then dsums(3)
		when :fours  	   	    then dsums(4)
		when :fives  	        then dsums(5)
		when :sixes             then dsums(6)
		when :"full house" 	    then counts.values.sort == [2,3] ? @dice.sum : 0
		when :"four of a kind"  then fours ? fours * 4 : 0
		when :"little straight" then @dice.sort == [1,2,3,4,5] ? 30 : 0
		when :"big straight"    then @dice.sort == [2,3,4,5,6] ? 30 : 0
		when :choice   			then @dice.sum
		else 0
		end
	end

	private
	def dsums(n)
		@dice.sum { _1 == n ? n : 0}
	end

	# %i[ones twos threes fours fives sixes].each_with_index do |name, index|
  	# 	define_method(name) do
	# 		dsums(index + 1)
	# 	end
	# end
end