class Poker
	VALUES = "23456789TJQKA".chars.zip(2..14).to_h

	def initialize(hands)
		@hands = hands
	end

	def best_hand
		scores = @hands.to_h { |hand| [hand, score(hand)] }
		best = scores.values.max
		scores.select { |_hand, score| score == best }.keys
	end

	private

	def score(hand)
		values = hand.map { |card| VALUES[ card[0...-1] == "10" ? "T" : card[0...-1] ] }.sort.reverse
		suits  = hand.map { |card| card[-1] }
		counts = values.tally

		straight = straight_high(values)
		flush = suits.uniq.one?

		groups = counts
			.sort_by { |value, count| [-count, -value] }
			.flat_map { |value, count| [value] * count }

		rank =
			if    straight && flush            then 8
			elsif counts.value?(4)             then 7
			elsif counts.values.sort == [2, 3] then 6
			elsif flush                        then 5
			elsif straight                     then 4
			elsif counts.value?(3)             then 3
			elsif counts.values.count(2) == 2  then 2
			elsif counts.value?(2)             then 1
			else  0
			end

		rank == 4 || rank == 8 ? [rank, straight] : [rank, *groups]
	end

	def straight_high(values)
		sorted = values.sort
		return 5 if sorted == [2, 3, 4, 5, 14]
		sorted.each_cons(2).all? { |a, b| b == a + 1 } ? sorted.last : nil
	end
end