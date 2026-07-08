Node = Struct.new(:value, :left, :right)

class Zipper
	def self.from_tree(tree)
		new(tree, [])
	end

	def initialize(focus, path)
		@focus = focus
		@path = path
	end

	def value
		@focus.value
	end

	def set_value(value)
		Zipper.new(Node.new(value, @focus.left, @focus.right), @path)
	end

	def left
		return nil unless @focus.left

		Zipper.new(@focus.left, @path + [{ direction: :left, parent: @focus }])
	end

	def right
		return nil unless @focus.right

		Zipper.new(@focus.right, @path + [{ direction: :right, parent: @focus }])
	end

	def set_left(left)
		Zipper.new(Node.new(@focus.value, left, @focus.right), @path)
	end

	def set_right(right)
		Zipper.new(Node.new(@focus.value, @focus.left, right), @path)
	end

	def up
		return nil if @path.empty?

		crumb = @path[-1]
		parent = crumb[:parent]

		rebuilt_parent =
	  		if crumb[:direction] == :left
	    		Node.new(parent.value, @focus, parent.right)
	  		else
	    		Node.new(parent.value, parent.left, @focus)
	  		end

		Zipper.new(rebuilt_parent, @path[0...-1])
	end

	def to_tree
		zipper = self
		zipper = zipper.up while zipper.up
		zipper.focus
	end

	def ==(other)
		other.is_a?(Zipper) && @focus == other.focus && @path == other.path
	end

	protected

	attr_reader :focus, :path
end
