class CustomSet

	def initialize(arr)
		@set = Hash.new(nil)
		arr.each { add(_1) }
	end

	def empty?
		@set.size == 0
	end

	def add(ele)
		@set[ele] = nil
		self
	end

	def size
		@set.size
	end

	def members
		@set.keys
	end

	def member?(ele)
		@set.key? ele
	end

	def union(other)
		CustomSet.new( members + other.members )
	end

	def intersection(other)
		intersect = []
		@set.keys.each { intersect << _1 if other.member?(_1) }
		intersect
	end

	def difference(other)
		@set.keys.reject { other.member?(_1) }
	end

	def subset?(other)
		@set.keys.each {  return false if !other.member?(_1) }
		true
	end

	def disjoint?(other)
		@set.keys.map { !other.member?(_1) }.all?
	end

	def ==(other)
		return false unless size == other.size
		subset?(other)
	end

end