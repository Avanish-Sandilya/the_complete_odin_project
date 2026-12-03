

const randomNumber = Math.floor(Math.random()*3)+1;

function getComputerChoice(num){
    if(num===1){
        return "rock";
    }else if(num===2){
        return "paper";
    }else{
        return "scissors";
    }
}

function getResult(humanChoice,computerChoice){
    if(humanChoice===computerChoice){
        return "draw";
    }
    else if((humanChoice==="rock" && computerChoice==="paper")||(humanChoice==="paper"&&computerChoice==="scissors")||
    (humanChoice==="scissors"&&computerChoice==="rock")){
        return "computer wins";
    }
    else{
        return "human wins";
    }
}

function playRound(){
    const userChoice = prompt("Enter rock, paper or scissors");
    const computer = getComputerChoice(randomNumber);
    console.log(`computer choice: ${computer}`);
    console.log(`user choice: ${userChoice}`);
    console.log(getResult(userChoice,computer));
}

let userScore=0;
let ComputerScore=0;
let rounds =0;

playRound();
