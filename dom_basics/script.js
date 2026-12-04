const container = document.querySelector("#container");

const content = document.createElement("div");
content.classList.add("content");
content.textContent = "This is content";
container.appendChild(content);

const redText = document.createElement("p");
redText.classList.add("redText");
redText.textContent = "Hey I am red";
redText.style.color = "red";
container.insertBefore(redText,content);

const blueH3 = document.createElement("h3");
blueH3.classList.add("blueH3");
blueH3.textContent = "I am a blue h3";
blueH3.style.color = "blue";
container.appendChild(blueH3);

const wrapperDiv = document.createElement("div");
wrapperDiv.classList.add("wrapperDiv");

const wrappedH1 = document.createElement("h1");
wrappedH1.textContent = "I am in a div";
wrapperDiv.appendChild(wrappedH1);

const wrappedP = document.createElement("p");
wrappedP.textContent = "ME TOO"
wrapperDiv.appendChild(wrappedP);

container.appendChild(wrapperDiv);