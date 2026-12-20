# frozen_string_literal: true
require './lib/player'

describe Player do
  describe "#initialize" do
    subject(:player){Player.new("Zen","X")}
    it "creates player with given name and symbol" do
      expect(player.name).to eq("Zen")
      expect(player.symbol).to eq("X")
    end
  end
end
