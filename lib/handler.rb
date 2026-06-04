# frozen_string_literal: true

class Handler
  def call(event)
    raise NotImplementedError,
          "#{self.class} must implement the `call` method"
  end
end
