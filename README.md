# Consistent Hashing Ring

A ZeroCourse project for Course 9.2: Consensus and Replication.

## What You'll Build

Implement a consistent hashing ring with virtual nodes. When servers are added or removed, only a minimal number of keys need to be remapped — unlike modulo hashing where everything moves.

### Key Methods

| Method | Description |
|--------|-------------|
| `hash_key(key)` | Hash a key to a position on the ring (MD5-based) |
| `add_server(name)` | Add a server with virtual nodes |
| `remove_server(name)` | Remove a server and its virtual nodes |
| `get_server(key)` | Find which server owns a key (clockwise walk) |
| `get_servers(key, count)` | Get N distinct servers for replication |
| `redistribution_count(server, keys)` | Count keys that would move if server added |
| `size` | Number of virtual node points on ring |
| `empty?` | Whether ring has any servers |
| `to_s` | ASCII visualization of the ring |

## Getting Started

1. Install dependencies: `bundle install`
2. Run the tests: `bundle exec rspec`
3. Open `lib/consistent_hashing.rb` and implement each method.

## Tips

- Start with `hash_key` — use MD5 to map any string to a 32-bit integer.
- `add_server` creates virtual nodes named "server:0", "server:1", etc.
- Store the ring as a sorted array of `[hash_position, server_name]` pairs.
- `get_server` walks clockwise: find the first position >= key's hash (use binary search).
- If the key's hash is past the last position, wrap around to the first server.
- `get_servers` walks clockwise collecting distinct servers for replication.
- `redistribution_count` should NOT modify the ring — snapshot, simulate, compare.

## Running Tests

```bash
bundle exec rspec                               # Run all tests
bundle exec rspec --format doc                  # Verbose output
bundle exec rspec spec/ -e "get_server"         # Run only specific tests
```
