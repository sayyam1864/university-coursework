function processData() {
  const input = document.getElementById("dataInput").value;
  let data = input.split(",").map(x => parseFloat(x.trim())).filter(x => !isNaN(x));

  data.sort((a, b) => a - b);

  const sortedData = data.join(", ");
  const min = data[0];
  const max = data[data.length - 1];
  const range = max - min;
  const k = Math.ceil(1 + 3.3 * Math.log10(data.length));
  const classWidth = Math.ceil(range / k);

  const intervals = [];
  let start = min;
  for (let i = 0; i < k; i++) {
    let end = start + classWidth - 1;
    let midpoint = (start + end) / 2;
    let freq = data.filter(x => x >= start && x <= end).length;
    intervals.push({ start, end, midpoint, freq });
    start += classWidth;
  }

  const sumFrequencies = intervals.reduce((acc, cur) => acc + cur.freq, 0);
  const mean = (data.reduce((a, b) => a + b, 0) / data.length).toFixed(2);

  const freqMap = {};
  data.forEach(val => freqMap[val] = (freqMap[val] || 0) + 1);
  const maxFreq = Math.max(...Object.values(freqMap));
  const modes = Object.keys(freqMap).filter(key => freqMap[key] === maxFreq);

  const median = (data.length % 2 === 0)
    ? ((data[data.length / 2 - 1] + data[data.length / 2]) / 2).toFixed(2)
    : data[Math.floor(data.length / 2)];

  // Output rendering
  document.getElementById("sortedData").innerHTML = `<b>Sorted Data:</b> ${sortedData}`;
  document.getElementById("interval").innerHTML = `<b>Range:</b> ${range}, <b>Classes:</b> ${k}, <b>Class Width:</b> ${classWidth}`;

  let tableHTML = `
    <table>
      <tr>
        <th>Class Interval</th>
        <th>Midpoint</th>
        <th>Frequency</th>
      </tr>`;
  intervals.forEach(intvl => {
    tableHTML += `<tr>
      <td>${intvl.start} - ${intvl.end}</td>
      <td>${intvl.midpoint}</td>
      <td>${intvl.freq}</td>
    </tr>`;
  });
  tableHTML += `</table>`;
  document.getElementById("frequencyTable").innerHTML = tableHTML;

  document.getElementById("summary").innerHTML = `
    <p><b>Total Frequency:</b> ${sumFrequencies}</p>
    <p><b>Mean:</b> ${mean}</p>
    <p><b>Median:</b> ${median}</p>
    <p><b>Mode:</b> ${modes.join(", ")}</p>
  `;

  // Render the Chart for Mean, Mode, and Median
  const ctx = document.getElementById('statisticsChart').getContext('2d');
  new Chart(ctx, {
    type: 'bar',
    data: {
      labels: ['Mean', 'Median', 'Mode'],
      datasets: [{
        label: 'Statistical Values',
        data: [mean, median, modes.length === 1 ? modes[0] : 'Multiple Modes'],
        backgroundColor: ['#4CAF50', '#FF5722', '#2196F3'],
        borderColor: ['#388E3C', '#D32F2F', '#1976D2'],
        borderWidth: 1
      }]
    },
    options: {
      scales: {
        y: {
          beginAtZero: true
        }
      },
      responsive: true
    }
  });
}
