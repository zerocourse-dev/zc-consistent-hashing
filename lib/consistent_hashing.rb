# frozen_string_literal: true

require "digest"

# Consistent Hashing Ring
#
# Implement a consistent hashing ring with virtual nodes.
# When servers are added or removed, only a minimal number of keys
# need to be remapped — unlike modulo hashing where everything moves.
#
# Implement in order:
#   1. hash_key — deterministic hashing using MD5
#   2. add_server / remove_server — manage ring topology
#   3. get_server — find which server owns a key
#   4. get_servers — get N servers for replication
#   5. redistribution_count — measure key movement
#   6. to_s — ASCII visualization

class ConsistentHashRing
  attr_reader :virtual_nodes, :servers

  # Initialize the hash ring.
  #
  # @param virtual_nodes [Integer] number of virtual nodes per server (default 150)
  #
  # Example:
  #   ring = ConsistentHashRing.new(virtual_nodes: 3)
  #   ring.servers  # => []
  def initialize(virtual_nodes: 150)
    raise NotImplementedError, "Implement ConsistentHashRing#initialize"
  end

  # Hash a key to a position on the ring (0..2^32-1).
  # Uses MD5 for deterministic, well-distributed hashing.
  #
  # @param key [String] the key to hash
  # @return [Integer] position on the ring
  def hash_key(key)
    raise NotImplementedError, "Implement ConsistentHashRing#hash_key"
  end

  # Add a server to the ring with virtual nodes.
  # Each virtual node is hashed as "server_name:i" where i is the index.
  #
  # @param server_name [String] the server to add
  # @return [self]
  #
  # Example:
  #   ring.add_server("web1")
  #   ring.servers  # => ["web1"]
  def add_server(server_name)
    raise NotImplementedError, "Implement ConsistentHashRing#add_server"
  end

  # Remove a server and all its virtual nodes from the ring.
  #
  # @param server_name [String] the server to remove
  # @return [self]
  def remove_server(server_name)
    raise NotImplementedError, "Implement ConsistentHashRing#remove_server"
  end

  # Find which server owns a given key.
  # Walk clockwise from the key's hash position to find the next server.
  #
  # @param key [String] the key to look up
  # @return [String, nil] the server name, or nil if ring is empty
  #
  # Example:
  #   ring.add_server("web1")
  #   ring.get_server("user:123")  # => "web1"
  def get_server(key)
    raise NotImplementedError, "Implement ConsistentHashRing#get_server"
  end

  # Get N distinct servers for a key (for replication).
  # Walk clockwise, collecting distinct servers until we have enough.
  #
  # @param key [String] the key to look up
  # @param count [Integer] number of servers wanted
  # @return [Array<String>] up to `count` distinct server names
  def get_servers(key, count)
    raise NotImplementedError, "Implement ConsistentHashRing#get_servers"
  end

  # Count how many keys would move if a server is added.
  # Does NOT actually add the server.
  #
  # @param server_name [String] server to hypothetically add
  # @param keys [Array<String>] keys to check
  # @return [Integer] number of keys that would move
  def redistribution_count(server_name, keys)
    raise NotImplementedError, "Implement ConsistentHashRing#redistribution_count"
  end

  # Return the number of points on the ring (all virtual nodes).
  #
  # @return [Integer]
  def size
    raise NotImplementedError, "Implement ConsistentHashRing#size"
  end

  # Check if the ring is empty.
  #
  # @return [Boolean]
  def empty?
    raise NotImplementedError, "Implement ConsistentHashRing#empty?"
  end

  # Visualize the ring as a string showing servers and their positions.
  #
  # @return [String] ring visualization
  def to_s
    raise NotImplementedError, "Implement ConsistentHashRing#to_s"
  end
end
