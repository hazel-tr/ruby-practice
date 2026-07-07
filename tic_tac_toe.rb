class Player
  attr_reader :name, :symbol

  def initialize(name, symbol)
    @name = name
    @symbol = symbol
  end
end

class Board
  WINNING_LINES = [ [0, 1, 2], [3, 4, 5], [6, 7, 8], [0, 3, 6], [1, 4, 7], [2, 5, 8],[0, 4, 8], [2, 4, 6]]

  attr_reader :cells

  def initialize
    @cells = ["1", "2", "3", "4", "5", "6", "7", "8", "9"]
  end

  def display
    puts
    puts " #{@cells[0]} | #{@cells[1]} | #{@cells[2]} "
    puts "---+---+---"
    puts " #{@cells[3]} | #{@cells[4]} | #{@cells[5]} "
    puts "---+---+---"
    puts " #{@cells[6]} | #{@cells[7]} | #{@cells[8]} "
    puts
  end

  def valid_move?(position)
    index = position - 1
    index.between?(0, 8) && @cells[index] != "X" && @cells[index] != "O"
  end

  def place_marker(position, symbol)
    @cells[position - 1]= symbol
  end

  def full?
    @cells.all? { |cell| cell == "X" || cell == "O" }
  end

  def winner?(symbol)
    WINNING_LINES.any? do |line|
      line.all? { |index| @cells[index] == symbol }
    end
  end
end

class Game
  def initialize
    @board = Board.new
    @players = [
      Player.new("Player 1", "X"),
      Player.new("Player 2", "O")
    ]
    @current_player_index = 0
  end

  def play
    puts "Welcome to Tic Tac Toe!"

    loop do
      @board.display
      current_player = @players[@current_player_index]

      position = ask_for_move(current_player)
      @board.place_marker(position, current_player.symbol)

      if @board.winner?(current_player.symbol)
        @board.display
        puts "#{current_player.name} wins!"
        break
      end

      if @board.full?
        @board.display
        puts "It's a draw!"
        break
      end

      switch_player
    end
  end

  private

  def ask_for_move(player)
    loop do
      print "#{player.name} (#{player.symbol}), choose a position 1-9: "
      position = gets.chomp.to_i

      return position if @board.valid_move?(position)

      puts "Invalid move. Try again."
    end
  end

  def switch_player
    @current_player_index = @current_player_index == 0 ? 1 : 0
  end
end

Game.new.play