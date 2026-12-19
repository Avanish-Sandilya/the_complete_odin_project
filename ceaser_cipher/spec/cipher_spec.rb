require './cipher'

# frozen_string_literal: true

describe 'cipher and decipher method' do
  describe '#cipher' do
    it 'returns a string with letters offset by 3 letters forward' do
      expect(cipher('abc', 3)).to eq('def')
    end
  end

  describe '#decipher' do
    it 'returns a string offset by 3 letters backward' do
      expect(decipher('abc', 3)).to eq('xyz')
    end
  end
end
