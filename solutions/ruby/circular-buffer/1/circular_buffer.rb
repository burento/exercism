class CircularBuffer
	class BufferEmptyException < StandardError; end
	class BufferFullException < StandardError; end

	def initialize(capacity)
		@buffer = Array.new(capacity)
		@capacity = capacity
		@read_index = 0
		@write_index = 0
		@size = 0
	end

	def read
		raise BufferEmptyException if @size.zero?

		value = @buffer[@read_index]
		@buffer[@read_index] = nil
		@read_index = (@read_index + 1) % @capacity
		@size -= 1
		value
	end

	def write(value)
		raise BufferFullException if @size == @capacity

		@buffer[@write_index] = value
		@write_index = (@write_index + 1) % @capacity
		@size += 1
	end

	def write!(value)
		read if @size == @capacity
		write(value)
	end

	def clear
		@buffer = Array.new(@capacity)
		@read_index = 0
		@write_index = 0
		@size = 0
	end

	# # Linked List
	# attr_reader 	:buffer, :used, :head

	# def initialize(buffer)
	# 	@buffer, @used, @head = buffer, 0, nil
	# end

	# def clear
	# 	@used, @head = 0, nil
	# end

	# def read
	# 	raise BufferEmptyException unless @used > 0
	# 	data, @head, @used = @head.data, @head.next, @used-1
	# 	data
	# end

	# def write(value)
	# 	raise BufferFullException if @used == @buffer
	# 	node, @used = Node.new(value), @used+1
	# 	if @used == 1 
	# 		@head = node
	# 		return
	# 	end
	# 	step = @head
	# 	step = step.next until !step.next
	# 	step.next = node
	# 	return
	# end

	# def write!(value)
	# 	if @used == @buffer
	# 		read
	# 	end
	# 	write(value)
	# end
end

# class Node
# 	attr_accessor	:next
# 	attr_reader		:data

# 	def initialize(data)
# 		@data, @next = data, nil
# 	end
# end