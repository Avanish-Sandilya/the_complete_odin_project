const container = document.querySelector(".sketchboard");
const promptButton = document.querySelector(".prompt-button");
const resetButton = document.querySelector(".reset-button");
const gridSize = 960;


function createGrid(size){
    container.innerHTML="";
    const cellSize = gridSize/size;

    for(let i=0;i<size*size;i++){
        const cell = document.createElement("div");
        cell.classList.add("cell");
        cell.style.width = `${cellSize}px`;
        cell.style.height= `${cellSize}px`;
        container.appendChild(cell);
    }

}

promptButton.addEventListener('click', ()=>{
    const size = Number(prompt("Enter size of grid"));
    if(!Number.isInteger(size) || size<1 || size >100){
        alert("size should be less than 100 and greater than 0");
        return;
    }
    createGrid(size);
})



container.addEventListener("mouseover",(event)=>{
    if(!event.target.matches(".cell")){
        return;
    }
    event.target.classList.add("painted");
})

resetButton.addEventListener('click',()=>{
    location.reload();
})

createGrid(16);