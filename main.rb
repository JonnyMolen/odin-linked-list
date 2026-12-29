require_relative 'linked_list'

list = LinkedList.new
p list.pop       # nil
%w[dog cat parrot hamster snake turtle].each { |a| list.append(a) }
puts list        # all six, then nil
p list.at(2)     # "parrot"
p list.shift     # "dog"
p list.pop       # "turtle"
p list.size      # 4
puts list        # ( cat ) -> ( parrot ) -> ( hamster ) -> ( snake ) -> nil