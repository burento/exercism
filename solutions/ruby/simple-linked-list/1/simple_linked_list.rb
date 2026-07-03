class Element
	attr_accessor	:next
	attr_reader		:datum

	def initialize(datum)
		@datum = datum
		@next = nil
	end

	def ==(other)
		if !other
			@datum == other
		else
			@datum == other.datum
		end
	end
end

class SimpleLinkedList
	attr_reader :head

	def initialize(values = [])
		@head = nil
		values.each { |value| push(Element.new(value)) }
	end

	def push(element)
		element.next = @head
		@head = element
		self
	end

	def pop
		return nil unless @head

		element = @head
		@head = @head.next
		element.next = nil
		element
	end

	def to_a
		values = []
		node = @head

		while node
			values << node.datum
			node = node.next
		end

		values
	end

	def reverse!
		previous = nil
		current = @head

		while current
			following = current.next
			current.next = previous
			previous = current
			current = following
		end

		@head = previous
		self
	end
end