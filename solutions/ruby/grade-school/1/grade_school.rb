class School
	attr_reader		:roster

	def initialize
		@roster = Hash.new { |h, k| h[k] = [] }
	end

	def roster
		@roster.keys.sort.map { |k| @roster[k].sort }.flatten
	end

	def add(name, grade)
		return false if student_body.include?(name)
		@roster[grade] << name
		true
	end

	def grade(grade)
		@roster[grade].sort
	end

	def student_body 
		@roster.values.flatten
	end	
end