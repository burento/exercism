module FoodChain
	def self.song
		intro = "I know an old lady who swallowed a"

		fchain = { "fly" => { :line => "I don't know why she swallowed the fly. Perhaps she'll die."},
				"spider" => { :line => "It wriggled and jiggled and tickled inside her.", :quip => " that wriggled and jiggled and tickled inside her." },
				"bird" 	 => { :line => "How absurd to swallow a bird!"}, 
				"cat" 	 => { :line => "Imagine that, to swallow a cat!" }, 
				"dog"    => { :line => "What a hog, to swallow a dog!" }, 
				"goat"   => { :line => "Just opened her throat and swallowed a goat!" }, 
				"cow"    => { :line => "I don't know how she swallowed a cow!" }, 
				"horse"  => { :line => "She's dead, of course!" }, 
		}
		outro = []
		animals = fchain.keys
		animals.length.times do |verse|
			if verse == animals.length - 1
				outro << "#{intro} #{animals[verse]}."
				outro << "#{fchain[animals[verse]][:line]}"
				break
			end
			(0..verse).to_a.reverse_each do |idx|
				if idx == verse
					outro << "#{intro} #{animals[idx]}."
					outro << fchain[animals[idx]][:line]
				end
				if idx > 0
					outro << "She swallowed the #{animals[idx]} to catch the #{animals[idx-1]}#{fchain[animals[idx-1]].key?(:quip) ? fchain[animals[idx-1]][:quip] : '.'}"
				elsif idx == 0 && verse > 0
					outro << fchain[animals[idx]][:line]
				end
			end
			outro << ""
		end
		outro.join("\n") + "\n"
	end
end