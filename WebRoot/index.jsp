<%@ page language="java" import="java.util.*" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
session.removeAttribute("room11EventTriggered");
session.removeAttribute("room12EventTriggered");
session.removeAttribute("room13EventTriggered");
session.removeAttribute("room21EventTriggered");
session.removeAttribute("room22EventTriggered");
session.removeAttribute("room23EventTriggered");
session.removeAttribute("room31EventTriggered");
session.removeAttribute("room32EventTriggered");
session.removeAttribute("room33EventTriggered");
%>

<%
String path = request.getContextPath();
String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>

<%
 int hp=20;
 int redKey=0,greenKey=0,blueKey=0;
 int poison=0;
 
 Random rand=new Random();
 int monsterRoom=rand.nextInt(3)+1;
%>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <base href="<%=basePath%>">
    
    <title>初始房间</title>
	<meta http-equiv="pragma" content="no-cache">
	<meta http-equiv="cache-control" content="no-cache">
	<meta http-equiv="expires" content="0">    
	<meta http-equiv="keywords" content="keyword1,keyword2,keyword3">
	<meta http-equiv="description" content="This is my page">
	<!--
	<link rel="stylesheet" type="text/css" href="styles.css">
	-->
  </head>
  
  <body>
  	<h1 align="center">欢迎来到这个世界</h1>
    <h2>你好！调查员！</h2>
    <p>黑暗吞噬了你的意识，良久，你仿佛在某种不属于这个世界的梦魇中苏醒。<br>还记得自己身在何处吗？<br>你小心地查看周围。四周是陌生的石墙，空气里弥漫着潮湿危险的气息。<br></p>
    <p>在这座自时间之外蜿蜒的迷宫中，传说只有集齐<strong><span style="color: red;">红</span>、<span style="color: green;">绿</span>、<span style="color: blue;">蓝</span>三把钥匙</strong>，才能打开尽头那扇沉重的大门。</p>
    <p style="color: gray;"><i><s>脚下的路扑朔，迎接你的真的是自由吗？抑或是……另一个深渊?</s></i></p>
    <p>时间的使者<strong><i>廷达罗斯猎犬</i></strong>为你带来了钥匙；<strong><i>修格斯</i></strong>低语着，有影子在暗夜中蠕动；<strong><i>阿撒托斯</i></strong>打碎了美梦，不可名状的恐惧污染了你的精神……</p>
    <p>你的<strong>初始生命值</strong></mark>是：</strong><span style="color: red"><strong><i><%= hp %></i></strong></span></p>
    <p style="color: red;"><strong>你……准备好迎接那些不可触及的秘密了吗？</strong></p>
    <a href="room11.jsp?hp=<%=hp%>&redKey=<%=redKey%>&greenKey=<%=greenKey%>&blueKey=<%=blueKey%>&poison=<%=poison%>&monsterRoom=<%=monsterRoom%>">进入房间</a>
    
    <br><br>
    <p style="color: gray; font-size: 14">PS:世界观来自克苏鲁的呼唤，COC TRPG赛高！
    <br>
    PPS:我也不知道是不是哪里的bug，从来没集齐过三把钥匙，可能是逻辑问题，游玩体验糟糕请见谅> <
    <br>
    PPPS:这个软件写页面太累了，初始房间已然烬，后面的都是简单粗暴力大砖飞了，很丑:p
    <br>
    PPPPS:页脚的水印小猫很可爱！圣火昭昭，圣火耀耀，凡我弟子，喵喵喵喵！
    </p>

<footer style="position: fixed; bottom: -35px; width: 100%; text-align: center; background-color: #f0f0f0; padding: 5px 0;">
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
