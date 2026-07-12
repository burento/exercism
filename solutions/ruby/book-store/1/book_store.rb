class BookStore
	PRICE = 8

	SET_PRICES = {
		0 => 0,
		1 => 8,
		2 => 2 * PRICE * 0.95,
		3 => 3 * PRICE * 0.90,
		4 => 4 * PRICE * 0.80,
		5 => 5 * PRICE * 0.75
	}

	def self.calculate_price(basket)
		counts = basket.tally.values.sort.reverse
		cheapest(counts)
	end

	def self.cheapest(counts, memo = {})
		counts = counts.reject(&:zero?).sort.reverse
		return 0 if counts.empty?

		memo[counts] ||= begin
			available_indexes = (0...counts.length).to_a

			(1..available_indexes.length).map do |size|
				available_indexes.combination(size).map do |indexes|
					remaining = counts.dup
					indexes.each do |index|
						remaining[index] -= 1
					end
					SET_PRICES[size] + cheapest(remaining, memo)
				end.min
			end.min
		end
	end
end