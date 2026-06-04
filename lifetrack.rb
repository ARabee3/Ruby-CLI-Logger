#!/usr/bin/env ruby
# frozen_string_literal: true

require_relative 'lib/life_event'
require_relative 'lib/event_router'
require_relative 'lib/handlers/console_handler'
require_relative 'lib/handlers/file_handler'
require_relative 'lib/handlers/sqlite_handler'

class LifeTrackCLI
  MENU_OPTIONS = {
    '1' => 'Work session',
    '2' => 'Study session',
    '3' => 'Exercise session',
    '4' => 'Meal'
  }.freeze

  COLORS = {
    reset:  "\e[0m",
    bold:   "\e[1m",
    cyan:   "\e[36m",
    green:  "\e[32m",
    yellow: "\e[33m",
    red:    "\e[31m",
    dim:    "\e[2m"
  }.freeze

  def initialize
    @router = EventRouter.new
    @router.register(ConsoleHandler.new)
    @router.register(FileHandler.new)
    @router.register(SQLiteHandler.new)
  end

  def run
    print_banner
    loop do
      display_menu
      choice = gets.chomp

      break if choice == '5'

      if MENU_OPTIONS.key?(choice)
        log_event(MENU_OPTIONS[choice])
      else
        error('Invalid option. Try again.')
      end
    end

    success('Goodbye!')
  end

  private

  def print_banner
    puts
    puts "#{color(:cyan)}╔══════════════════════════════════════╗#{color(:reset)}"
    puts "#{color(:cyan)}║#{color(:bold)}          L I F E T R A C K          #{color(:reset)}#{color(:cyan)}║#{color(:reset)}"
    puts "#{color(:cyan)}╚══════════════════════════════════════╝#{color(:reset)}"
    puts
  end

  def display_menu
    puts "#{color(:bold)}What would you like to log?#{color(:reset)}"
    puts
    MENU_OPTIONS.each do |key, value|
      puts "  #{color(:cyan)}[#{key}]#{color(:reset)} #{value}"
    end
    puts "  #{color(:dim)}[5] Exit#{color(:reset)}"
    puts
    print "#{color(:bold)}Choose an option: #{color(:reset)}"
  end

  def log_event(type)
    puts
    prompt('Description')
    description = gets.chomp

    prompt('Duration (minutes)')
    duration = gets.chomp

    puts

    event = LifeEvent.new(
      type: type,
      description: description,
      duration: duration
    )

    @router.dispatch(event)
    success('Event logged.')
    puts
  end

  def prompt(label)
    print "  #{color(:dim)}#{label}: #{color(:reset)}"
  end

  def success(msg)
    puts "  #{color(:green)}✓ #{msg}#{color(:reset)}"
  end

  def error(msg)
    puts "  #{color(:red)}✗ #{msg}#{color(:reset)}"
    puts
  end

  def color(name)
    COLORS.fetch(name)
  end
end

LifeTrackCLI.new.run if __FILE__ == $PROGRAM_NAME
