# frozen_string_literal: true

require './lib/player'

describe Player do
  describe "#initialize" do
    subject(:player){Player.new("A","X")}
    it "creates a player with name and symbol" do
      expect(player).to have_attributes(name:"A",symbol:"X")
    end
  end
end
