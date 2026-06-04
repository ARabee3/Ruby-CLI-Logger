# frozen_string_literal: true

require_relative '../handler'

class SlackHandler < Handler
  def call(event)
    # Simulates posting to Slack — in production this would hit an API
    puts "[SLACK] Would notify: #{event.to_s}"
  end
end
