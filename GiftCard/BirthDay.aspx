<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BirthDay.aspx.cs" Inherits="GiftCard.BirthDay" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Happy Birthday!</title>
  <style>
    body {
      margin: 0;
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      flex-direction: column;
      background: linear-gradient(120deg, #ff6b6b, #7ad1ff, #ffd76b, #ff9fb5, #c8ffb3);
      background-size: 400% 400%;
      animation: gradientMove 12s ease infinite;
      font-family: "Comic Sans MS", cursive, sans-serif;
      overflow: hidden;
    }

    @keyframes gradientMove {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    h1 {
      font-size: 3em;
      color: white;
      text-shadow: 2px 2px 6px rgba(0,0,0,0.4);
      animation: float 3s ease-in-out infinite;
    }

    @keyframes float {
      0%, 100% { transform: translateY(0); }
      50% { transform: translateY(-15px); }
    }

    .balloon {
      width: 60px;
      height: 80px;
      border-radius: 50% 50% 50% 50%;
      position: absolute;
      bottom: -100px;
      animation: rise 10s linear infinite;
    }

    @keyframes rise {
      0% { transform: translateY(100vh) scale(1); opacity: 1; }
      100% { transform: translateY(-120vh) scale(1.2); opacity: 0; }
    }

    /* Button inspired by uiverse.io */
    .btn {
      margin-top: 20px;
      background: #fff;
      border: none;
      padding: 12px 24px;
      border-radius: 50px;
      font-size: 1.1em;
      font-weight: bold;
      cursor: pointer;
      box-shadow: 0 4px 20px rgba(0,0,0,0.2);
      transition: all 0.3s ease;
    }
    .btn:hover {
      background: #ff9fb5;
      color: white;
      transform: translateY(-3px);
      box-shadow: 0 6px 25px rgba(0,0,0,0.3);
    }

    /* Card inspired by uiverse.io */
    .card {
      margin-top: 30px;
      background: rgba(255,255,255,0.85);
      border-radius: 20px;
      padding: 20px 30px;
      text-align: center;
      max-width: 300px;
      box-shadow: 0 4px 20px rgba(0,0,0,0.2);
      animation: pop 1s ease;
    }

    @keyframes pop {
      0% { transform: scale(0.7); opacity: 0; }
      100% { transform: scale(1); opacity: 1; }
    }

    /* Confetti */
    .confetti {
      position: fixed;
      width: 10px;
      height: 10px;
      background-color: red;
      top: 100%;
      opacity: 0.8;
      animation: shootUp 1s ease-out forwards;
    }

    @keyframes shootUp {
      0% { transform: translateY(0) scale(1); opacity: 1; }
      100% { transform: translateY(-110vh) scale(0.5); opacity: 0; }
    }
  </style>
</head>
<body>
  <h1>🎉 Happy Birthday! 🎂</h1>

  <button class="btn" onclick="launchConfetti()">💌 Gửi lời chúc</button>

  <div class="card">
    <p>Chúc bạn một ngày sinh nhật thật vui vẻ, tràn đầy hạnh phúc và bất ngờ! 🥳</p>
  </div>

  <div class="balloon" style="left:20%; background:#ff9fb5;"></div>
  <div class="balloon" style="left:40%; background:#7ad1ff; animation-delay: 2s;"></div>
  <div class="balloon" style="left:60%; background:#ffd76b; animation-delay: 4s;"></div>
  <div class="balloon" style="left:80%; background:#c8ffb3; animation-delay: 6s;"></div>

  <script>
    function launchConfetti() {
      for (let i = 0; i < 30; i++) {
        const confetti = document.createElement('div');
        confetti.className = 'confetti';
        confetti.style.left = Math.random() * 100 + 'vw';
        confetti.style.backgroundColor = randomColor();
        confetti.style.animationDuration = (0.7 + Math.random() * 0.5) + 's';
        document.body.appendChild(confetti);

        setTimeout(() => confetti.remove(), 1500);
      }
    }

    function randomColor() {
      const colors = ['#ff6b6b','#7ad1ff','#ffd76b','#ff9fb5','#c8ffb3'];
      return colors[Math.floor(Math.random() * colors.length)];
    }
  </script>
</body>
</html>

