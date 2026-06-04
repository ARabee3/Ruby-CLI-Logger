# frozen_string_literal: true

require_relative '../handler'

class FileHandler < Handler
  LOG_FILE = 'lifetrack_events.log'

  def call(event)
    File.open(LOG_FILE, 'a') do |file|
      file.puts event.to_s
    end
  end
end
