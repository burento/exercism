module Change
	class ImpossibleCombinationError < StandardError; end
	class NegativeTargetError < StandardError; end

	def self.generate(coins, total)
		raise NegativeTargetError if total.negative?
		return [] if total.zero?

		coins = coins.sort.select { |coin| coin <= total }

		best = Array.new(total + 1)
		best[0] = []

		(1..total).each do |amount|
			coins.each do |coin|
				next if coin > amount
				next unless best[amount - coin]

				candidate = best[amount - coin] + [coin]

				if best[amount].nil? || candidate.length < best[amount].length
					best[amount] = candidate
				end
			end
		end

    	raise ImpossibleCombinationError unless best[total]

    	best[total].sort
  	end
end