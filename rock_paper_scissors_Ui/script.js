const buttons = document.querySelectorAll(".game-button");

let humanChoice="";



function getComputerChoice(){
    const options = ["rock","paper","scissors"]
    return options[Math.floor(Math.random()*3)]
}

function playRound(humanChoice){

    const computerChoice = getComputerChoice();
    let message;

    if (humanChoice === computerChoice) {
        message = `Tie! You both chose ${humanChoice}.`;
    } else if (
        (humanChoice === "rock" && computerChoice === "scissors") ||
        (humanChoice === "paper" && computerChoice === "rock") ||
        (humanChoice === "scissors" && computerChoice === "paper")
    ) {
        message = `You win! ${humanChoice} beats ${computerChoice}.`;
    } else {
        message = `You lose! ${computerChoice} beats ${humanChoice}.`;
    }

    document.querySelector(".result").textContent = message;


}

buttons.forEach((button)=>{
    button.addEventListener('click' ,()=>{
        humanChoice = button.textContent.toLocaleLowerCase();
        playRound(humanChoice);
    })
})