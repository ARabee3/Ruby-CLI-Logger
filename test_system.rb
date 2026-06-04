#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative 'lib/life_event'
require_relative 'lib/event_router'
require_relative 'lib/handlers/console_handler'
require_relative 'lib/handlers/file_handler'
require_relative 'lib/handlers/sqlite_handler'

puts '=== Functional Test ==='
puts

# Test 1: LifeEvent
puts '1. LifeEvent creation and immutability:'
event = LifeEvent.new(type: 'Study', description: 'Ruby SOLID', duration: 45)
puts "   Created: #{event}"
puts "   Type: #{event.type}, Duration: #{event.duration}"

begin
  event.instance_variable_set(:@type, 'Work')
  puts '   ERROR: Event was mutable!'
rescue FrozenError
  puts '   ✓ Event is frozen (immutable)'
end

puts

# Test 2: Handler base class enforces contract
puts '2. Handler contract enforcement:'
begin
  Handler.new.call(event)
rescue NotImplementedError => e
  puts "   ✓ NotImplementedError raised: #{e.message}"
end

puts

# Test 3: EventRouter dispatch
puts '3. EventRouter dispatch (all outputs fire):'
router = EventRouter.new
router.register(ConsoleHandler.new)
router.register(FileHandler.new)
router.register(SQLiteHandler.new)
puts '   Dispatching event to 3 handlers...'
router.dispatch(event)
puts '   ✓ All handlers fired without error'

puts

# Test 4: File output
puts '4. File output verification:'
if File.exist?('lifetrack_events.log')
  lines = File.readlines('lifetrack_events.log').map(&:chomp)
  puts "   Log file has #{lines.length} line(s)."
  puts "   Last entry: #{lines.last}"
else
  puts '   ERROR: Log file not found!'
end

puts

# Test 5: SQLite output
puts '5. SQLite output verification:'
db = SQLite3::Database.new('lifetrack.db')
db.results_as_hash = true
rows = db.execute('SELECT * FROM events ORDER BY id DESC LIMIT 1')
if rows.any?
  row = rows.first
  puts "   Last DB entry: #{row['type']} — #{row['description']} (#{row['duration']} min)"
  count = db.execute('SELECT COUNT(*) AS c FROM events').first['c']
  puts "   Total events in DB: #{count}"
else
  puts '   ERROR: No events found in SQLite!'
end

puts

# Test 6: Router has no concrete class names
puts '6. SOLID Check — Router file contents:'
router_source = File.read('lib/event_router.rb')
concrete_names = %w[ConsoleHandler FileHandler SQLiteHandler SlackHandler].select do |name|
  router_source.include?(name)
end
if concrete_names.empty?
  puts '   ✓ No concrete handler names in EventRouter'
else
  puts "   ✗ Violation: #{concrete_names.join(', ')} found in router!"
end

puts
puts '=== All Tests Complete ==='
