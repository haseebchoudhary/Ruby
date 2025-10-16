class TicTacToe
  BOARD_ROWS = 3
  BOARD_COLS = 10
  WINNING_LENGTH = 3
  EMPTY_CELL = " "
  
  # Color codes for enhanced visuals
  COLORS = {
    red: "\e[31m",
    green: "\e[32m",
    yellow: "\e[33m",
    blue: "\e[34m",
    magenta: "\e[35m",
    cyan: "\e[36m",
    white: "\e[37m",
    bold: "\e[1m",
    reset: "\e[0m",
    bg_red: "\e[41m",
    bg_green: "\e[42m",
    bg_yellow: "\e[43m",
    bg_blue: "\e[44m"
  }
  

  def initialize
    @board = Array.new(BOARD_ROWS) { Array.new(BOARD_COLS, EMPTY_CELL) }
    @current_player = "X"
    @game_exited = false
  end


  def display_board
    puts "\n#{colorize('╔═══════════════════════════════════════════╗', :cyan)}"
    puts "#{colorize('║', :cyan)}#{colorize('            CURRENT BOARD', :bold)}#{colorize('                ║', :cyan)}"
    puts "#{colorize('╠═══════════════════════════════════════════╣', :cyan)}"
    
    # Column numbers header
    print "#{colorize('║', :cyan)} "
    (1..BOARD_COLS).each { |i| print "#{colorize(i.to_s.center(3), :yellow)} " }
    puts "#{colorize('║', :cyan)}"
    puts "#{colorize('╠═══════════════════════════════════════════╣', :cyan)}"
    
    @board.each_with_index do |row, index|
      display_row_with_separators(row, index + 1)
      display_separator_line(index) unless index == BOARD_ROWS - 1
    end
    puts "#{colorize('╚═══════════════════════════════════════════╝', :cyan)}"
    puts
  end


  def display_row_with_separators(row, row_number)
    print "#{colorize('║', :cyan)}#{colorize(row_number.to_s, :yellow)} "
    
    display_row = row.map do |cell|
      if cell_is_empty?(cell)
        colorize("·", :white)
      elsif cell == "X"
        colorize("X", :red, :bold)
      else
        colorize("O", :blue, :bold)
      end
    end
    
    puts "#{display_row.join(' │ ')} #{colorize('║', :cyan)}"
  end


  def display_separator_line(row_index)
    return if row_index >= BOARD_ROWS - 1
    print "#{colorize('║', :cyan)} "
    separator = Array.new(BOARD_COLS, "───").join("┼")
    puts "#{colorize(separator, :cyan)} #{colorize('║', :cyan)}"
  end


  def display_move_prompt
    player_color = @current_player == "X" ? :red : :blue
    print "\n#{colorize('🎯 Player', :white)} #{colorize(@current_player, player_color, :bold)}#{colorize(', enter your move:', :white)}\n"
    print "#{colorize('   Format: row[1-3] col[1-10] or type', :cyan)} #{colorize('exit', :yellow)} #{colorize('to quit', :cyan)}\n"
    print "#{colorize('   ➤ ', :green)}"
  end


  def make_move
    loop do
      display_move_prompt
      input = get_player_input
      if input == :exit
        @game_exited = true
        break
      end
      row, col = input
      if valid_move?(row, col)
        place_mark(row, col)
        break
      else
        puts "#{colorize('   ❌ Invalid move!', :red)} #{colorize('Choose an empty cell within range.', :yellow)}"
      end
    end
  end


  def get_player_input
    input = gets.chomp
    if input.downcase.strip == 'exit' || input.downcase.strip == 'quit'
      return :exit if confirm_exit
      return get_player_input
    end
    if input.strip.empty?
      puts "#{colorize('   ⚠️  Input cannot be empty!', :yellow)}"
      return get_player_input
    end
    parse_input(input)
  rescue StandardError => e
    puts "#{colorize('   ❌ Error:', :red)} #{colorize(e.message, :yellow)}#{colorize('. Please try again.', :white)}"
    get_player_input
  end


  def place_mark(row, col)
    @board[row][col] = @current_player
  end


  def valid_move?(row, col)
    position_in_bounds?(row, col) && cell_is_empty?(@board[row][col])
  end


  def position_in_bounds?(row, col)
    row.between?(0, BOARD_ROWS - 1) && col.between?(0, BOARD_COLS - 1)
  end


  def cell_is_empty?(cell)
    cell == EMPTY_CELL
  end


  def confirm_exit
    print "\n#{colorize('🤔 Are you sure you want to exit?', :yellow)} #{colorize('(y/n):', :cyan)} "
    choice = gets.chomp.downcase
    if choice == 'y' || choice == 'yes'
      puts "\n#{colorize('👋 Game exited. Thanks for playing!', :green)}"
      return true
    else
      puts "#{colorize('🎮 Continuing game...', :cyan)}"
      return false
    end
  end


  def parse_input(input)
    return input if input == :exit
    numbers = input.split.map(&:to_i)
    if numbers.size != 2
      puts "#{colorize('   ⚠️  Please enter TWO numbers separated by a space!', :yellow)}"
      return get_player_input
    end
    row = numbers[0] - 1
    col = numbers[1] - 1
    [row, col]
  end


  def winning_sequence_from?(start_row, start_col)
    winning_directions.each do |delta_row, delta_col|
      consecutive_count = count_consecutive_marks(start_row, start_col, delta_row, delta_col)
      return true if consecutive_count == WINNING_LENGTH
    end
    false
  end


  def winner?
    each_board_position do |row, col|
      next unless @board[row][col] == @current_player
      return true if winning_sequence_from?(row, col)
    end
    false
  end


  def count_consecutive_marks(start_row, start_col, delta_row, delta_col)
    consecutive_count = 1     
    (WINNING_LENGTH - 1).times do |step|
      next_row = start_row + delta_row * (step + 1)
      next_col = start_col + delta_col * (step + 1)    
      break unless position_in_bounds?(next_row, next_col)
      break unless @board[next_row][next_col] == @current_player
      consecutive_count += 1
    end
    consecutive_count
  end


  def winning_directions
    [
      [0, 1],   # Horizontal (right)
      [1, 0],   # Vertical (down)
      [1, 1],   # Diagonal (down-right)
      [1, -1]   # Diagonal (down-left)
    ]
  end


 def draw?
    @board.flatten.none? { |cell| cell_is_empty?(cell) }
  end


  def switch_player
    @current_player = (@current_player == "X") ? "O" : "X"
  end


  def play
    display_welcome_message
    display_board
    game_loop
  rescue StandardError => e
    puts "#{colorize('❌ Unexpected error occurred:', :red)} #{colorize(e.message, :yellow)}"
  ensure
    puts "\n#{colorize('🎮 Thanks for playing!', :green)}" unless @game_exited
  end


  def handle_interrupt
    puts "\n"
    if confirm_exit
      @game_exited = true
      exit
    else
      display_board
    end
  end


  def display_welcome_message
    puts "\n#{colorize('╔══════════════════════════════════════════════════════╗', :magenta)}"
    puts "#{colorize('║', :magenta)}#{colorize('                🎮 TIC TAC TOE 🎮', :bold)}#{colorize('                 ║', :magenta)}"
    puts "#{colorize('║', :magenta)}#{colorize('              Extended 3×10 Board', :cyan)}#{colorize('               ║', :magenta)}"
    puts "#{colorize('╠══════════════════════════════════════════════════════╣', :magenta)}"
    puts "#{colorize('║', :magenta)} #{colorize('🎯 Goal:', :yellow)} #{colorize('Get 3 in a row (horizontal, vertical, diagonal)', :white)} #{colorize('║', :magenta)}"
    puts "#{colorize('║', :magenta)} #{colorize('🔴 Player X', :red)} #{colorize('vs', :white)} #{colorize('🔵 Player O', :blue)}#{colorize('                           ║', :magenta)}"
    puts "#{colorize('║', :magenta)} #{colorize('💡 Tip:', :green)} #{colorize('Type', :white)} #{colorize('exit', :yellow)} #{colorize('at any time to quit', :white)}#{colorize('                ║', :magenta)}"
    puts "#{colorize('╚══════════════════════════════════════════════════════╝', :magenta)}"
  end


  def game_loop
    loop do
      make_move
      break if @game_exited  
      display_board
      if winner?
        announce_winner
        break
      elsif draw?
        announce_draw
        break
      else
        switch_player
      end
    end
  end


  def announce_winner
    player_color = @current_player == "X" ? :red : :blue
    puts "\n#{colorize('🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉', :yellow)}"
    puts "#{colorize('🏆', :yellow)} #{colorize('CONGRATULATIONS!', :bold)} #{colorize('🏆', :yellow)}"
    puts "#{colorize('🎊 Player', :white)} #{colorize(@current_player, player_color, :bold)} #{colorize('WINS!', :green, :bold)} #{colorize('🎊', :white)}"
    puts "#{colorize('🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉🎉', :yellow)}"
  end


  def announce_draw
    puts "\n#{colorize('🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝', :cyan)}"
    puts "#{colorize('🤝', :cyan)} #{colorize('IT\'S A DRAW!', :bold)} #{colorize('🤝', :cyan)}"
    puts "#{colorize('🎯 Great game, both players! 🎯', :yellow)}"
    puts "#{colorize('🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝🤝', :cyan)}"
  end


  def each_board_position
    (0...BOARD_ROWS).each do |row|
      (0...BOARD_COLS).each do |col|
        yield(row, col)
      end
    end
  end

  private

  def colorize(text, *styles)
    return text if styles.empty?
    
    color_codes = styles.map { |style| COLORS[style] }.compact.join
    "#{color_codes}#{text}#{COLORS[:reset]}"
  end
end
begin
  game = TicTacToe.new
  
  # Handle Ctrl+C gracefully
  Signal.trap("INT") do
    game.handle_interrupt
  end
  
  game.play
rescue StandardError => e
  puts "\e[31m❌ Program error: \e[33m#{e.message}\e[0m"
end