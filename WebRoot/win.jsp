<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>胜利！</title>
</head>
<body>
<h1> 恭喜你，调查员！你集齐了三把钥匙！</h1>
<p>大门缓缓打开，光明穿透黑暗，你成功逃离了迷宫。
</p>
<p>前进吧，要坚信路在脚下。</p>
<p>未来一片坦途。</p>

<!-- 重新开始按钮 -->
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
