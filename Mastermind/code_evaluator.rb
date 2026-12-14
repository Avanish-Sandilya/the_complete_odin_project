class CodeEvaluator
  def self.evaluate_code(code, guess)
    exact = 0
    no_exact_match = []
    code.each_with_index do |color, index|
      if color == guess[index]
        exact += 1
      else
        no_exact_match.push(color)
      end
    end
    "#{exact} exact matches and #{evaluate_code_partial(guess, no_exact_match)} partial matches"
  end

  def self.evaluate_code_partial(guess, no_exact_match)
    partial = 0
    guess_copy = guess.dup

    no_exact_match.each do |color|
      if guess_copy.include?(color)
        partial += 1
        guess_copy.delete_at(guess_copy.index(color))
      end
    end

    partial
  end
  private_class_method :evaluate_code_partial
end
