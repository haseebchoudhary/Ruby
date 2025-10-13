require 'date'

class Event
  attr_accessor :title, :description, :date

  def initialize(date)
    @date = date
    input_details
  end

  def input_details
    loop do
      puts "Enter the Title (required):"
      @title = gets.chomp.strip
      break unless @title.empty?
      puts "Title cannot be Empty"
    end

    puts "Enter the Description (optional):"
    @description = gets.chomp.strip
  end

  def to_s
    if @description.empty?
      return @title
    else
      return "#{@title} - #{@description}"
    end
  end
end

class Calendar
  def initialize
    @events = {}
  end

  def add_event
    puts "Enter the Date (YYYY-MM-DD):"
    begin
      date_input = gets.chomp.strip
      if date_input.empty?
        puts "Date is required"
        return
      end
      date = Date.parse(date_input)
    rescue ArgumentError
      puts "Invalid Date Format. Please Try Again!"
      return
    end

    event = Event.new(date)
    @events[date] ||= []
    @events[date] << event    
    puts "Added Event on #{date}"
  end

  def get_valid_date(prompt = nil)
    puts prompt if prompt
    loop do
      puts "Enter a date (YYYY-MM-DD): "
      input = gets.chomp
      if input =~ /^\d{4}-\d{2}-\d{2}$/
        begin
          date = Date.strptime(input, "%Y-%m-%d")
          puts "Valid date: #{date}"
          return date
        rescue ArgumentError
          puts "Invalid date value (e.g., 2025-02-30). Please try again."
        end
      else
        puts "Please use format YYYY-MM-DD (e.g., 2025-10-09)."
      end
    end
  end

  def show_events(date)
    events_list = @events[date]
    return unless events_list
    
    events_list.each_with_index do |event, index|
      number = index + 1
      puts "#{number}. #{event}"
    end
  end

  def update_event
    date = get_valid_date("Enter the date you want to update:")
    return unless date && @events[date]
    
    show_events(date)
    puts "Enter the number of the event:"
    index = gets.chomp.to_i - 1
    event = @events[date][index]
    
    if event
      puts "Enter the new Title:"
      new_title = gets.chomp.strip
      puts "Enter the New Description:"
      new_desc = gets.chomp.strip

      event.title = new_title unless new_title.empty?
      event.description = new_desc unless new_desc.empty?
      puts "Event Updated"
    else
      puts "Invalid Event Number"
    end
  end

  def delete_event
    date = get_valid_date("Enter the Date (YYYY-MM-DD):")
    return unless date && @events[date]
    
    show_events(date)
    puts "Enter the number of the event:"
    index = gets.chomp.to_i - 1
    removed = @events[date].delete_at(index)
    
    if removed
      puts "Removed Event: #{removed.title}"
      @events.delete(date) if @events[date].empty?
    else 
      puts "Invalid selection"
    end
  end

  def show_calendar_view
    puts "Enter month (1-12): "
    month = gets.chomp.to_i
    puts "Enter year: "
    year = gets.chomp.to_i
    
    begin
      first_day_of_month = Date.new(year, month, 1)
    rescue ArgumentError
      puts "Invalid month or year."
      return
    end

    month_name = Date::MONTHNAMES[month]
    puts "\nCalendar for #{month_name} #{year}"
    puts "Sun Mon Tue Wed Thu Fri Sat"
    
    spaces_count = first_day_of_month.wday
    print "    " * spaces_count
    
    days_in_month = Date.new(year, month, -1).day

    (1..days_in_month).each do |day_number|
      current_date = Date.new(year, month, day_number)
      if @events.key?(current_date)
        print day_number.to_s.rjust(2) + "* "
      else
        print day_number.to_s.rjust(2) + "  "
      end
      print " " unless current_date.saturday?
      puts if current_date.saturday?
    end
    puts "\n"
    puts "(* = day has events)"
  end

  def view_events
    puts "\n1. Day Wise\n2. Month Wise\n3. Year Wise\n4. Calendar View"
    puts "Choose option: "
    option = gets.chomp.to_i

    case option
    when 1
      date = get_valid_date("Enter date (YYYY-MM-DD):")
      if date && @events[date]
        puts "\nEvents on #{date}:"
        show_events(date)
      else
        puts "No events found."
      end

    when 2
      puts "Enter month and year (YYYY-MM): "
      month_input = gets.chomp.strip
      puts "\nEvents in #{month_input}:"
      events_found = false
      
      @events.keys.sort.each do |date|
        if date.strftime("%Y-%m") == month_input
          puts "#{date}:"
          @events[date].each { |e| puts "  - #{e}" }
          events_found = true
        end
      end
      puts "No events found." unless events_found

    when 3
      puts "Enter year (YYYY): "
      year_input = gets.chomp.strip
      puts "\nEvents in #{year_input}:"
      events_found = false
      
      @events.keys.sort.each do |date|
        if date.year.to_s == year_input
          puts "#{date}:"
          @events[date].each { |e| puts "  - #{e}" }
          events_found = true
        end
      end
      puts "No events found." unless events_found
    
    when 4
      show_calendar_view
    else
      puts "Invalid option."
    end
  end

  def run
    loop do
      puts "\n--- Calendar Menu ---"
      puts "1. Add Event"
      puts "2. Update Event"
      puts "3. Delete Event"
      puts "4. View Events"
      puts "5. Exit"
      puts "Choose an option: "
      choice = gets.chomp.to_i
      
      case choice
      when 1 then add_event
      when 2 then update_event
      when 3 then delete_event
      when 4 then view_events
      when 5
        puts "Goodbye!"
        break
      else
        puts "Invalid choice!"
      end
    end
  end
end

calendar = Calendar.new
calendar.run