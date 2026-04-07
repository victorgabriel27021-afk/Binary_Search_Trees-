class Node
	attr_accessor :data, :left, :right

	def initialize(data)
		@data = data
		@left = nil
		@right = nil
	end
end

class Tree
	attr_accessor :root

	def initialize(array)
		@root = build_tree(array)
	end

	def build_tree(array)
		return nil if array.empty?

		array = array.sort.uniq
		mid = array.length / 2

		root = Node.new(array[mid])

		root.left = build_tree(array[0...mid])
		root.right = build_tree(array[mid+1..-1])

		root
	end

	def include?(value, node = @root)
		return false if node.nil?
		return true if node.data == value

		if value < node.data
			include?(value, node.left)
		else
			include?(value, node.right)
		end
	end

	def insert(value, node = @root)
		return Node.new(value) if node.nil?

		if value < node.data
			node.left = insert(value,node.left)
		elsif value > node.data
			node.right = insert(value, node.right)
	    end

	    node
    end

	def delete(value, node = @root)
		return nil if node.nil?

		if value < node.data
			node.left = delete(value, node.left)
		elsif value > node.data
			node.right = delete(value, node.right)
		else
		
		#caso 1 e 2
		return node.right if node.left.nil?
		return node.left if node.right.nil?

		#caso 3
		min_larger_node = find_min(node.right)
		node.data = min_larger_node.data
		node.right = delete(min_larger_node.data, node.right)
	end

	node
end

    def find_min(node)
    	node = node.left while node.left
    	node 
    end

    def inorder(node = @root, result = [])
    	return result if node.nil?

    	inorder(node.left,result)
    	result << node.data
    	inorder(node.right, result)

    	result
    end

    def height(node)
    	return -1 if node.nil?

    	[height(node.left), height(node.right)].max + 1
    end

    def depth(value, node = @root, level = 0)
    	return nil if node.nil?
    	return level if node.data == value

    	if value < node.data
    		depth(value, node.left, level + 1)
    	else
    		depth(value,node.right, level + 1)
    	end
    end

    def balanced?(node = @root)
    	return true if node.nil?

    	left_height = height(node.left)
    	right_height = height(node.right)

    	return false if (left_height - right_height).abs > 1

    	balanced?(node.left) && balanced?(node.right)
    end

    def rebalance
    	values = inorder
    	@root = build_tree(values)
    end
end

tree = Tree.new([1, 2, 3, 4, 5, 6, 7])
p tree.inorder