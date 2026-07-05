class Node
	attr_accessor	:next, :prev
	attr_reader		:data

	def initialize(data)
		@data, @next, @prev = data, nil, nil
	end
end

class Deque
	attr_accessor 	:head, :tail
	attr_reader 	:count
	def initialize
		@head, @tail, @count = nil, nil, 0
	end

	def push(data)
		node = Node.new(data)
		@count += 1
		if !@head
			@head, @tail = node, node 
		else
			prev = @tail
			node.prev = prev
			prev.next = node
			@tail = node
		end
	end

	def unshift(data)
		node = Node.new(data)
		if @head
			node.next = @head
			@head.prev = node
			@head = node
		else
			@head, @tail = node, node 
		end
		@count += 1
	end

	def delete(data)
		return unless @head
		curr = @head
		if @head.data == data 
			shift
		else
			while curr != nil
				if curr.data == data
					if curr.next == nil 
						pop
					else
						prev, nxt = curr.prev, curr.next
						prev.next = nxt
						nxt.prev = prev
						@count -= 1
					end
					
					break
				end
				curr = curr.next
			end
		end
		
	end

	def pop
		return nil if !@head
		@count -= 1
		data = @tail.data
		if @count == 0
			@head, @tail = nil, nil
		else
			temp = @tail.prev
			temp.next = nil
			@tail = temp
		end
		data
	end

	def shift
		return nil if !@head
		@count -= 1
		data = @head.data
		if @count == 0
			@head, @tail = nil, nil
		else
			temp = @head.next
			temp.prev = nil
			@head = temp
		end
		data
	end
end