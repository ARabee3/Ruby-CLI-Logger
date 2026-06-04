# frozen_string_literal: true

require 'sqlite3'
require_relative '../handler'

class SQLiteHandler < Handler
  DB_FILE = 'lifetrack.db'

  def initialize
    @db = SQLite3::Database.new(DB_FILE)
    @db.results_as_hash = true
    create_table unless table_exists?
  end

  def call(event)
    @db.execute(
      'INSERT INTO events (timestamp, type, description, duration) VALUES (?, ?, ?, ?)',
      [event.timestamp.to_s, event.type, event.description, event.duration]
    )
  end

  private

  def create_table
    @db.execute(<<-SQL)
      CREATE TABLE events (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        timestamp TEXT NOT NULL,
        type TEXT NOT NULL,
        description TEXT NOT NULL,
        duration INTEGER NOT NULL
      );
    SQL
  end

  def table_exists?
    result = @db.execute(
      "SELECT name FROM sqlite_master WHERE type='table' AND name='events';"
    )
    result.any?
  end
end
