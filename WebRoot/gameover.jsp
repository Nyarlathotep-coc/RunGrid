<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>游戏结束</title>
</head>
<body>
<h1> 你的生命值降为0！</h1>
<p>黑暗吞噬了你的意识…游戏结束。</p>

<form action="index.jsp" method="get">
    <input type="hidden" name="hp" value="20">
    <input type="hidden" name="redKey" value="0">
    <input type="hidden" name="greenKey" value="0">
    <input type="hidden" name="blueKey" value="0">
    <input type="hidden" name="poison" value="0">
    <input type="submit" value="重新开始">
</form>

<hr>
<footer style="position: fixed; bottom: -20px; width: 100%; text-align: center; background-color: #f0f0f0; padding: 5px 0;">
  作者：计算机2306 祚祯祺 233230605
  <br>
  <pre style="display: inline-block; margin: 0; font-family:'Microsoft YaHei';"><strong>
.  ᶻ 𝗓  .ᐟ
/ᐠ &gt; ˕ &lt;マ
</strong>
  </pre>
  <br>
</footer>
</body>
</html>
