



function getComputerChoice(){
    const num = Math.floor(Math.random()*3)+1;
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
        return `computer wins, ${computerChoice} beats ${humanChoice}`;
    }
    else{
        return `user wins, ${humanChoice} beats ${computerChoice}`;
    }
}



const gameButton = document.querySelector(".button-container");
const roundResult=document.querySelector(".result");

gameButton.addEventListener('click' , (event)=>{
    if (!event.target.matches(".game-button")) return;
    const humanChoice=event.target.textContent.toLowerCase();
    const result = getResult(humanChoice,getComputerChoice());
    roundResult.textContent=result;
})
