require "debug"

class Object
  def td = tap { debugger }
  def tp = tap { puts it }
end
