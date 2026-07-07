class Poker
	CARD_VALUES = ("2".."10").to_h { |card| [card, card.to_i] }
					.merge("J" => 11, "Q" => 12, "K" => 13, "A" => 14)
					.freeze

	class Hand
		attr_reader :cards, :faces, :suits, :face_values, :rank
		
		def initialize(cards)
			@cards = cards
			@faces = cards.map { |card| card[0...-1] }
			@suits = cards.map { |card| card[-1] }
			@face_values = faces.map { |face| CARD_VALUES[face] }.sort.reverse
		end

		def score
			# [rank, primary_group_value, secondary_group_value, kickers...]
			if straight_flush?
				[8, straight_high]
			elsif four_of_a_kind?
				[7, *grouped_values]
			elsif full_house?
				[6, *grouped_values]
			elsif flush?
				[5, *face_values]
			elsif straight?
				[4, straight_high]
			elsif three_of_a_kind?
				[3, *grouped_values]
			elsif two_pair?
				[2, *grouped_values]
			elsif one_pair?
				[1, *grouped_values]
			else
				[0, *face_values]
			end
		end

		private 

		def counts
			@counts ||= face_values.tally
		end

		def grouped_values
			counts
				.sort_by { |value, count| [-count, -value] }
				.flat_map { |value, count| [value] * count }
		end

		def flush?
			suits.uniq.length == 1
		end

		def straight?
			!straight_high.nil?
		end

		def straight_flush?
			straight? && flush?
		end

		def straight_high
			values = face_values.sort

			return 5 if values == [2, 3, 4, 5, 14]

			values.each_cons(2).all? { |a, b| b == a + 1 } ? values.max : nil
		end

		def four_of_a_kind?
			counts.value?(4)
		end

		def full_house?
			counts.values.sort == [2, 3]
		end

		def three_of_a_kind?
			counts.value?(3)
		end

		def two_pair?
			counts.values.count(2) == 2
		end

		def one_pair?
			counts.values.count(2) == 1
		end
		
	end

	attr_reader 	:hands

	def initialize(hands)
		@hands = hands.map { |hand| Hand.new(hand) }
	end

	def best_hand
		best_score = hands.map(&:score).max

    	hands
			.select { |hand| hand.score == best_score }
			.map(&:cards)
  	end	
end