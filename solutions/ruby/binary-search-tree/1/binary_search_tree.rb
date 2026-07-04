class Node
	attr_accessor	:left, :right
	attr_reader		:data

	def initialize(data)
		@data = data
		@left, @right = nil, nil
	end
end

class Bst
	attr_accessor :root

	def initialize(data)
		@root = Node.new(data)
	end

	def data
		@root.data
	end

	def left
		@root.left
	end

	def right
		@root.right
	end

	def insert(data)
		insert_node(@root, Node.new(data))
	end

	def each(&block)
		return enum_for(:each) unless block_given?
		traverse(@root, &block)
	end

	private

	def insert_node(node, new_node)
		if new_node.data <= node.data
			node.left ? insert_node(node.left, new_node) : node.left = new_node
		else
			node.right ? insert_node(node.right, new_node) : node.right = new_node
		end
	end

	def traverse(node, &block)
		return unless node

		traverse(node.left, &block)
		yield node.data
		traverse(node.right, &block)
	end
end
