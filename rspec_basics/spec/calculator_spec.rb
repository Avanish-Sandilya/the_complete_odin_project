# frozen_string_literal: true
require './lib/calculator'
describe Calculator do
  describe "#add" do
    it "returns the sum of two numbers" do
      calculator=Calculator.new
      expect(calculator.add(5,2)).to eq(7)
    end
  end

  describe "#subtract" do
    it "returns a number after subtracting b from a" do
      calculator =Calculator.new
      expect(calculator.subtract(5,3)).to eq(2)
    end
  end

  describe "#multiply" do
    it "returns the product of two numbers" do
      calculator = Calculator.new
      expect(calculator.multiply(5,3)).to eq(15)
    end
  end

  describe "#divide" do
    it "returns the result after dividing a by b" do
      calculator = Calculator.new
      expect(calculator.divide(10,3)).to eq(3.33)
    end
  end
end
