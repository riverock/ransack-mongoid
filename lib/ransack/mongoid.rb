require "mongoid"
require "ransack"
require "ransack/mongoid/version"

module Ransack
  module Mongoid
  end
end

# Ransack 4 only wires itself into ActiveRecord and no longer loads adapters for other
# ORMs, so load the Mongoid adapter here, in the order ransack 2's MongoidAdapter did.
require "ransack/adapters/mongoid/ransack/constants"
require "ransack/adapters/mongoid/ransack/translate"
require "ransack/adapters/mongoid"
require "ransack/adapters/mongoid/ransack/visitor"
require "ransack/adapters/mongoid/ransack/nodes/condition"
require "ransack/adapters/mongoid/ransack/context"
