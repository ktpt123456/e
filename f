<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>학생의 잘못된 행동을 보았다</title>

<style>
  body {
    font-family: sans-serif;
    text-align: center;
    background: #f5f5f5;
    padding-top: 40px;
  }

  h1 {
    font-size: 22px;
    margin-bottom: 20px;
  }

  #container {
    position: relative;
    width: 260px;
    margin: 0 auto;
  }

  #arrow {
    width: 0;
    height: 0;
    border-left: 10px solid transparent;
    border-right: 10px solid transparent;
    border-bottom: 20px solid black;
    margin: 0 auto 5px;
  }

  #wheel {
    width: 250px;
    height: 250px;
    border-radius: 50%;
    border: 4px solid #333;
    background: conic-gradient(
      #ff9999 0deg 72deg,
      #ffd699 72deg 144deg,
      #ffb3e6 144deg 216deg,
      #b3d9ff 216deg 288deg,
      #c2f0c2 288deg 360deg
    );
    transition: transform 3s cubic-bezier(0.25, 0.8, 0.25, 1);
  }

  button {
    margin-top: 25px;
    padding: 10px 20px;
    font-size: 16px;
    cursor: pointer;
  }

  #result {
    margin-top: 20px;
    font-size: 16px;
    font-weight: bold;
  }
</style>
</head>

<body>

<h1>학생의 잘못된 행동을 보았다.<br>어떻게 할 것인가?</h1>

<div id="container">
  <div id="arrow"></div>
  <div id="wheel"></div>
</div>

<button onclick="spin()">지도한다 / 못 본 척한다</button>

<div id="result"></div>

<script>
const results = [
  "지도했는데 민원 및 고소 없이 해결됨",
  "지도했다고 보복성 민원 들어옴",
  "지도했다고 보복성 고소 당함",
  "못 본 채 했다가 반의 질서가 훼손됨",
  "못 본 채 해서 안전히 교직 생활을 영위함"
];

let currentRotation = 0;

function spin() {
  const spinAngle = Math.floor(Math.random() * 360) + 720;
  currentRotation += spinAngle;

  const wheel = document.getElementById("wheel");
  wheel.style.transform = `rotate(${currentRotation}deg)`;

  // 결과 계산
  const normalized = currentRotation % 360;
  const sectorSize = 360 / results.length;
  const index = Math.floor((360 - normalized) / sectorSize) % results.length;

  setTimeout(() => {
    document.getElementById("result").innerText =
      "결과: " + results[index];
  }, 3000);
}
</script>

</body>
</html>
