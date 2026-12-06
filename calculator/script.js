// ---------- math ----------
const add = (a, b) => a + b;
const subtract = (a, b) => a - b;
const multiply = (a, b) => a * b;
const divide = (a, b) => a / b;

function operate(operator, a, b) {
    if (operator === "+") return add(a, b);
    if (operator === "-") return subtract(a, b);
    if (operator === "*") return multiply(a, b);
    if (operator === "/") return divide(a, b);
}

// ---------- memory ----------
let firstNumber = null;
let operator = null;
let startFresh = false;     // true: next digit replaces the display

const display = document.querySelector(".display");
const buttons = document.querySelector(".calculator-buttons");

const OPERATORS = ["+", "-", "*", "/"];
const MAX_DIGITS = 12;

function showResult(a, op, b) {
    if (op === "/" && b === 0) {
        resetMemory();
        display.textContent = "Nice try!";
        return null;
    }
    const result = operate(op, a, b);
    // toPrecision fixes things like 0.1 + 0.2 and keeps long numbers short
    return Number(result.toPrecision(10));
}

function resetMemory() {
    firstNumber = null;
    operator = null;
    startFresh = true;
}

// ---------- handlers ----------
function handleDigit(digit) {
    const current = display.textContent;

    if (startFresh || current === "0" || isNaN(Number(current))) {
        display.textContent = digit;
        startFresh = false;
    } else if (current.length < MAX_DIGITS) {
        display.textContent = current + digit;
    }
}

function handleOperator(newOperator) {
    const current = Number(display.textContent);
    if (isNaN(current)) return;              // e.g. "Nice try!" is showing

    // already have a pair waiting and a second number typed: finish it first
    if (operator !== null && !startFresh) {
        const result = showResult(firstNumber, operator, current);
        if (result === null) return;         // divide by zero
        display.textContent = result;
        firstNumber = result;
    } else {
        firstNumber = current;
    }

    operator = newOperator;                  // also replaces a previous operator
    startFresh = true;
}

function handleEquals() {
    if (operator === null || startFresh) return;   // nothing to calculate

    const result = showResult(firstNumber, operator, Number(display.textContent));
    if (result === null) return;

    display.textContent = result;
    firstNumber = null;
    operator = null;
    startFresh = true;
}

function handleClear() {
    resetMemory();
    startFresh = false;
    display.textContent = "0";
}

// ---------- one listener for all buttons ----------
buttons.addEventListener("click", (event) => {
    if (!event.target.matches(".btn")) return;

    const value = event.target.textContent.trim();

    if (OPERATORS.includes(value)) handleOperator(value);
    else if (value === "=") handleEquals();
    else if (value === "clr") handleClear();
    else handleDigit(value);
});