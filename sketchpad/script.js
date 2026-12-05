const container = document.querySelector(".sketchpad-container");
const sizeButton = document.querySelector(".size-button");
const width = 960;

function createGrid(size){
    container.innerHTML="";
    const cellSize = width/size;
    for(let i=0 ; i<size*size;i++){
        const cell = document.createElement("div");
        cell.classList.add("cell");
        cell.style.width = `${cellSize}px`;
        cell.style.height=`${cellSize}px`;
        container.appendChild(cell);
    }
}

container.addEventListener('mouseover', (event)=>{
    if(!event.target.matches(".cell")){
        return;
    }
    event.target.classList.add("painted");
})


sizeButton.addEventListener('click', ()=>{
    const sizePrompt = Number(prompt("Enter number of cells"));
    if(!Number.isInteger(sizePrompt) || sizePrompt>100||sizePrompt<1){
        alert("size should be greater than 0 and less than 100");
        return;
    }
    createGrid(sizePrompt);

})

const reset = document.querySelector(".reset-button");
reset.addEventListener('click',()=>{
    location.reload();
})

createGrid(16);