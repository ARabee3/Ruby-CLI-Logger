# frozen_string_literal: true

require_relative '../handler'

class ConsoleHandler < Handler
  def call(event)
    puts event.to_s
  end
end
