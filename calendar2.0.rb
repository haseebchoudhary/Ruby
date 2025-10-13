require Date
class Event
    attr_accessor:title,description,date

    def initialize(date)
        @date=date
        input_details
    end
    
    def input_details
        loop do
            puts "Enter the Title(required):"
            @title=gets.chomp.strip
            break unless @title.empty?
            puts "Title cannot be Empty"
        end
        puts "Enter the Description(optional):"
        @description=gets.chomp.strip
    end


class Calendar
    def initialize 
        @events = {}
    end

    def add_event
        Puts "Enter Date(YYYY-MM-DD):"
        begin
        date_input=gets.chomp
        if date_input.empty?
            puts "Date cannot be Empty"
            return
        end

        date=Date.parse(date_input)
    rescue ArgumentError
        puts "Invalid Date.Please Try Again!"
        return
    end

    event=Event.new(date)
    @events[date] ||= []
    @events[date] << event
        puts "Event Added"
    end


def get_valid_date
  loop do
    print "Enter a date (YYYY-MM-DD): "
    input = gets.chomp

    if input =~ /^\d{4}-\d{2}-\d{2}$/             #  =~ is the Ruby operator for matching a regular expression.
      begin
        date = Date.strptime(input, "%Y-%m-%d")
        puts " Valid date: #{date}"
        return date
      rescue ArgumentError
        puts " Invalid date value (e.g., 2025-02-30). Please try again."
      end

    else
      puts " Please use format YYYY-MM-DD (e.g., 2025-10-09)."
    end
  end


    def update_event
        date=get_valid_date("Enter The Valid Date:")
        return unless date && events[date]
            show_events(date)
            puts "Select Event Number to update:"
            index=gets.chomp.to_i -1
            if event=@events[date][index]
                puts "Updating Event:#{event.title}"
                puts "New Title:"
                new_title=gets.chomp.strip
                puts "Event new Description:"
                new_description=gets.chomp.strip
                event.title=new_tittle unless new_title.empty?
                event.title=new_description unless new_description.empty?
                puts "Event Updated"
            else
                puts "Invalid Event Number"
            end
        else
            puts "No event on this date"
        end
    end



    def delete_event
        date=get_valid_date("Enter the Date of the event:")
        return unless date && event[date]
            show_events(date)
            puts "Select Event Number to delete:"
            index=gets.chomp.to_i -1
            removed=@events[date].delete_at(index)
            if removed
                puts "Deleted #{removed[:title]}"
                @events.delete(date) if @events[date].empty?
            else
                puts "Invalid Event Number"
            end
        else
            puts "No event on this date"
        end
    end

    def view_calender
        

    def view_events
        puts "\n1 Day Wise \n2 Month Wise \n3 Year Wise"
        puts "Choose"
        option=gets.chomp.to_i
        case option
        when 1
            date=get_valid_date("Enter Date (YYYY-MM-DD):")
            if date && date[event]
                puts "Events On #{date}"
                show_events(date)
            else
                puts "No Events found"
            end
        when 2
            print "Enter Month (YYYY-MM):"
            month=gets.chomp
            puts "Events On #{date}"
            @events.each do |date, evs|
                if date.start_with?(month)
                    puts "#{date}:"
                    evs.each { |e| puts "  - #{e[:title]}: #{e[:description]}" }
                end
            end
            when 3
                puts "Enter Year(YYYY):"
                year=gets.chomp
                puts "Events on #{year}"
                @event.each do |date , evs|
                    if date.start_with?(year)
                        puts "#{date}"
                        evs.each { |e| puts "  - #{e[:title]}: #{e[:description]}" }
                    end
                end
            else 
               puts "Invalid Option"
            end

    def show_events(date)
        @events[date].each_with_index do |event,i|
            puts "#{i+1}. #{event[:title]} - #{event[:description]}"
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
            print "Choose an option: "
            choice=gets.chomp.to_i

            case choice 
            when 1 then add_events
            when 2 then update_event
            when 3 then delete_events
            when 4 then view_events
            when 5 
                puts "Exit Program! GoodBye"
                break
            else
                puts "Invalid Choice"
            end
        end
    end
end

calendar=Calendar.new
calendar.run