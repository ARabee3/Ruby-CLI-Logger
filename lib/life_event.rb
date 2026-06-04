# frozen_string_literal: true

class LifeEvent
  attr_reader :timestamp, :type, :description, :duration

  def initialize(type:, description:, duration:)
    @timestamp   = Time.now
    @type        = type
    @description = description
    @duration    = duration.to_i

    freeze
  end

  def to_s
    "[#{timestamp.strftime('%Y-%m-%d %H:%M')}] #{type.upcase} — #{description} (#{duration} min)"
  end
end
