def computer_choice
  ["rock", "paper", "scissors"].sample
end

def user_choice
  puts "Enter rock, paper or scissors"
  gets.chomp.downcase.strip
end

def winner(comp_choice, user_choice)
  details = "user choice: #{user_choice} and computer choice: #{comp_choice}"

  case
  when user_choice == comp_choice
    "tie, #{details}"
  when (user_choice == "rock" && comp_choice == "scissors") ||
       (user_choice == "paper" && comp_choice == "rock") ||
       (user_choice == "scissors" && comp_choice == "paper")
    "user wins, #{details}"
  else
    "computer wins, #{details}"
  end
end

def rock_paper_scissors
  comp_choice = computer_choice
  player_choice = user_choice
  puts winner(comp_choice, player_choice)
end

rock_paper_scissors