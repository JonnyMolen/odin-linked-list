#represents the full list
class LinkedList
require_relative 'linked_list'

  def initialize
    @head = nil
  end

  # append
  def append(value)
  new_node = Node.new(value)

    if @head.nil?
      @head = new_node
    else
      current = @head
      until current.next_node.nil?    
        current = current.next_node
      end
      current.next_node = new_node
    end
  end

  # prepend
  def prepend(value)
    new_node = Node.new(value)
    new_node.next_node = @head
    @head = new_node
  end
  
  # size
  def size
    count = 0
    current = @head
    until current.nil?
      count += 1
      current = current.next_node
    end
    count
  end

  # head
  def head
    return [] if @head.nil?
    @head.value
  end

  # tail
  def tail
    return nil if @head.nil?

    current = @head
    until current.next_node.nil?
      current = current.next_node
    end

    current.value
  end

  # at(index)
  def at(index)
    count = 0
    current = @head

    until current.nil?
      return current.value if count == index
      count += 1
      current = current.next_node
    end
    return nil
  end
  
  # shift
  def shift
    return nil if @head.nil?
    removed = @head.value
    @head = @head.next_node
    removed
  end
  

  # pop
  def pop
    return nil if @head.nil?
    return shift if @head.next_node.nil?

    current = @head
    until current.next_node.next_node.nil?
      current = current.next_node
    end

    removed = current.next_node.value 
    current.next_node = nil
    removed
  end
  
  # contains?(value)
  def contains?(value)
    current = @head

    until current.nil?
      return true if current.value == value
      current = current.next_node
    end

    return false
  end
  
  # index(value)
  def index(value)
    count = 0
    current = @head

    until current.nil?
      return count if current.value == value
      count += 1
      current = current.next_node
    end

    return nil
  end
  
  # to_s
  def to_s
  return "" if @head.nil?

  result = ""
  current = @head

  until current.nil?
    result += "( #{current.value} ) -> "
    current = current.next_node
  end

  result + "nil"
  end
end


#contains instance variables
class Node
attr_accessor :value, :next_node

  def initialize(value = nil, next_node = nil)
    # save both
    @value = value
    @next_node = next_node
  end
end