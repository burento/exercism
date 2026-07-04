class Garden
	ROSTER = [:alice, :bob, :charlie, :david, :eve, :fred, :ginny, :harriet, :ileana, :joseph, :kincaid, :larry]
	PLANTS = { "G" => :grass, "C" => :clover, "R" => :radishes, "V" => :violets }

	def initialize(input)
		@garden = input
	end

	def method_missing(method_name, *arguments, &block)
		super unless ROSTER.include?(method_name.to_sym)
		idx = method_name[0]
		stop = ((((idx.bytes[0] - "a".bytes[0])+1)*2)-1)
		mid = @garden.index(/\n/) + 1
		plants = @garden[(stop-1)..stop] + @garden[(mid+stop-1)..(mid+stop)]
		plants.chars.map { |ch| PLANTS[ch] }
	end
end
