<%@ page language="java" import="java.util.*" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
int hp = Integer.parseInt(request.getParameter("hp"));
int redKey = Integer.parseInt(request.getParameter("redKey"));
int greenKey = Integer.parseInt(request.getParameter("greenKey"));
int blueKey = Integer.parseInt(request.getParameter("blueKey"));
int poison = Integer.parseInt(request.getParameter("poison"));

Boolean room11Event = (Boolean)session.getAttribute("room11EventTriggered");
if(room11Event == null) room11Event = false;

String msg = "";
if(!room11Event){
    Random rand = new Random();
    double event = rand.nextDouble();
    if(event < 0.33){
        if(redKey == 0){ redKey = 1; msg="你获得了红钥匙！"; }
        else msg="红钥匙你已经拿过了，空空如也。";
    }else{
        hp -= 5;
        msg="遇到怪物，生命值-5！";
    }
    session.setAttribute("room11EventTriggered", true);
}else{
    msg="房间内的事件已经触发过了，空空如也。";
}

if(poison > 0){ hp -= poison; msg += " 中毒伤害-" + poison; }
if(hp <= 0){ response.sendRedirect("gameover.jsp"); return; }
%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>房间11</title></head>
<body>
<h1>房间 (1,1)</h1>
<p>当前生命值：<%= hp %></p>
<p>红钥匙：<%= redKey %> | 绿钥匙：<%= greenKey %> | 蓝钥匙：<%= blueKey %></p>
<p>毒药等级：<%= poison %></p>
<p>事件：<%= msg %></p>
<hr>
<h3>移动方向</h3>
<a href="room12.jsp?hp=<%=hp%>&redKey=<%=redKey%>&greenKey=<%=greenKey%>&blueKey=<%=blueKey%>&poison=<%=poison%>">→ 向右</a><br>
<a href="room21.jsp?hp=<%=hp%>&redKey=<%=redKey%>&greenKey=<%=greenKey%>&blueKey=<%=blueKey%>&poison=<%=poison%>">↓ 向下</a>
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
