class CodeMaker
  CODE_ARRAY_SOURCE = ["R","B","G","Y","O","P"]
  attr_reader :code_array

  def initialize
    @code_array = Array.new(4){CODE_ARRAY_SOURCE.sample}
  end

  def to_s
    puts code_array
  end

end