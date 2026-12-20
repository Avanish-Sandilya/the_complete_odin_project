# frozen_string_literal: true

require './lib/board.rb'

describe Board do
  describe "#initialize" do
    subject(:board){Board.new}
    it "checks that board has 6 rows" do
      expect(board.grid.length).to eq(6)
    end

    it "gives each column a length of 7" do
      board.grid.each do |column|
        expect(column.length).to eq(7)
      end
    end
  end

  describe "#drop_piece" do
    subject(:board){Board.new}
    it "drops every piece to lowest available slot" do
      expect(board.drop_piece(3,'X')).to eq(5)
      expect(board.grid[5][3]).to eq('X')
    end

    it "drops the next piece above the existing piece" do
      board.drop_piece(3,'X')
      expect(board.drop_piece(3,'O')).to eq(4)
      expect(board.grid[4][3]).to eq('O')
      expect(board.grid[3][3]).to eq(' ')
    end

    it "rejects piece if column is full" do
      6.times do 
        board.drop_piece(3,"X")
      end
      expect(board.drop_piece(3,"X")).to eq("Column full")
    end

  end
end
