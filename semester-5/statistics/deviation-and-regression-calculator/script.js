function calculate() {
  const input = document.getElementById("numbersInput").value;
  const numbers = input.split(",").map(Number).filter(n => !isNaN(n));

  if (numbers.length === 0) {
    document.getElementById("resultArea").innerHTML = "Please enter valid numbers.";
    return;
  }

  const mean = numbers.reduce((sum, num) => sum + num, 0) / numbers.length;

  const variance = numbers
    .map(num => (num - mean) ** 2)
    .reduce((sum, squaredDiff) => sum + squaredDiff, 0) / numbers.length;

  const stdDeviation = Math.sqrt(variance);

  document.getElementById("resultArea").innerHTML = `
    Mean: ${mean.toFixed(2)}<br>
    Variance: ${variance.toFixed(2)}<br>
    Standard Deviation: ${stdDeviation.toFixed(2)}
  `;
}

function analyze() {
  const x = document.getElementById("xValues").value.split(",").map(Number);
  const y = document.getElementById("yValues").value.split(",").map(Number);

  if (x.length !== y.length || x.length === 0) {
    document.getElementById("regressionResult").innerHTML = "Please enter valid and equal-length X and Y values.";
    return;
  }

  const n = x.length;
  const meanX = x.reduce((a, b) => a + b, 0) / n;
  const meanY = y.reduce((a, b) => a + b, 0) / n;

  let numerator = 0, denominatorX = 0, denominatorY = 0;

  for (let i = 0; i < n; i++) {
    const dx = x[i] - meanX;
    const dy = y[i] - meanY;
    numerator += dx * dy;
    denominatorX += dx * dx;
    denominatorY += dy * dy;
  }

  const correlation = numerator / Math.sqrt(denominatorX * denominatorY);
  const slope = numerator / denominatorX;
  const intercept = meanY - slope * meanX;

  document.getElementById("regressionResult").innerHTML = `
    Mean of X: ${meanX.toFixed(3)}<br>
    Mean of Y: ${meanY.toFixed(3)}<br>
    Correlation (r): ${correlation.toFixed(3)}<br>
    Regression Line: Y = ${intercept.toFixed(3)} + ${slope.toFixed(3)}X
  `;
}
