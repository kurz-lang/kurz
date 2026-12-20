const readings = [18, 18.5, 19.5, 21, 22.5, 22, 21, 19, 18, 17];
let heating = false;
readings.forEach((_, i) => {
  const recent = readings.slice(Math.max(0, i - 2), i + 1);
  const average = recent.reduce((sum, reading) => sum + reading, 0) / recent.length;
  if (average < 19) heating = true;
  if (average > 21) heating = false;
  console.log(`${average.toFixed(2)} ${heating ? "on" : "off"}`);
});
