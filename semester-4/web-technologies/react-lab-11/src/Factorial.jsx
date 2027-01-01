import { useState } from "react";

function Factorial() {
    const [num, setNum] = useState("");
    const [result, setResult] = useState(null);


    const handleChange = (e) => {
        setNum(e.target.value);
    };


    const calculateFactorial = (n) => {
        if (n < 0) return "Invalid input";
        if (n === 0 || n === 1) return 1;

        let result = 1;
        for (let i = 2; i <= n; i++) {
            result *= i;
        }
        return result;
    };


    const handleSubmit = (e) => {
        e.preventDefault();
        const factorialResult = calculateFactorial(Number(num));
        setResult(factorialResult);
    };

    return (
        <div style={{ padding: "20px" }}>
            <h2>Factorial Calculator</h2>
            <form onSubmit={handleSubmit}>
                <input
                    type="number"
                    placeholder="Enter a number"
                    onChange={handleChange}
                    value={num}
                />
                <button type="submit">Calculate</button>
            </form>

            {result !== null && (
                <p>
                    Factorial of {num}: <strong>{result}</strong>
                </p>
            )}
        </div>
    );
}

export default Factorial;