	class ZebraPuzzle
		VALUES = [0, 1, 2, 3, 4]

		COLORS = %i[red green ivory yellow blue]
		NATIONALITIES = %i[englishman spaniard ukrainian norwegian japanese]
		PETS = %i[dog snail fox horse zebra]
		DRINKS = %i[coffee tea milk orange_juice water]
		HOBBIES = %i[dancing painting reading football chess]

		class << self
			attr_reader :colors, :nationalities, :pets, :drinks, :hobbies

			func = [[DRINKS, "_drinker", "drinks"], [PETS, "_owner", "pets"], [COLORS, "_habitant", "colors"],
					[HOBBIES, "_person", "hobbies"]]

			func.each do |con, adj, h|
				con.each do |name|
					define_method("#{name}#{adj}") do
						with_solved do
							nationalities.key(eval(h)[name]).to_s.capitalize
						end
					end
				end
			end
		end

		def self.solve
			VALUES.permutation.each do |color_positions|
				colors = COLORS.zip(color_positions).to_h

				next unless colors[:green] == colors[:ivory] + 1

				VALUES.permutation.each do |nationality_positions|
					nationalities = NATIONALITIES.zip(nationality_positions).to_h

					next unless nationalities[:englishman] == colors[:red]
					next unless nationalities[:norwegian] == 0
					next unless next_to?(nationalities[:norwegian], colors[:blue])

					VALUES.permutation.each do |drink_positions|
						drinks = DRINKS.zip(drink_positions).to_h

						next unless drinks[:coffee] == colors[:green]
						next unless drinks[:tea] == nationalities[:ukrainian]
						next unless drinks[:milk] == 2

						VALUES.permutation.each do |pet_positions|
							pets = PETS.zip(pet_positions).to_h

							next unless pets[:dog] == nationalities[:spaniard]

							VALUES.permutation.each do |hobby_positions|
								hobbies = HOBBIES.zip(hobby_positions).to_h

								next unless hobbies[:dancing] == pets[:snail]
								next unless hobbies[:painting] == colors[:yellow]
								next unless next_to?(hobbies[:reading], pets[:fox])
								next unless next_to?(hobbies[:painting], pets[:horse])
								next unless hobbies[:football] == drinks[:orange_juice]
								next unless hobbies[:chess] == nationalities[:japanese]

								@colors = colors
								@nationalities = nationalities
								@pets = pets
								@drinks = drinks
								@hobbies = hobbies
							end
						end
					end
				end
			end
		end

		def self.with_solved
			solve if @colors == nil
			yield
		end

		def self.next_to?(a, b)
			(a - b).abs == 1
		end
	end