# RunGrid

一个基于 JSP 的克苏鲁神话主题文字冒险游戏。你扮演一名调查员，在 3×3 的迷宫中探索房间、收集钥匙、对抗怪物，寻找逃离之路。

## 游戏背景

> 黑暗吞噬了你的意识。你在梦魇中苏醒，四周是陌生的石墙，空气里弥漫着潮湿危险的气息。在这座自时间之外蜿蜒的迷宫中，传说只有集齐 **红、绿、蓝三把钥匙**，才能打开尽头那扇沉重的大门。

世界观灵感来自洛夫克拉夫特的克苏鲁神话体系（COC TRPG）。

## 游戏玩法

- **3×3 网格迷宫**：从房间 (1,1) 出发，通过链接向右/向下移动，探索全部 9 个房间
- **收集钥匙**：每个房间首次进入可能获得 **红 / 绿 / 蓝 钥匙**，集齐三把即可获胜
- **随机事件**：进入房间可能遇到怪物（生命值 -5），也可能获得钥匙
- **生命值系统**：初始 20 HP，归零则游戏结束
- **中毒机制**：部分事件会叠加中毒层数，每步额外扣血
- **怪物房间**：游戏开始时随机选择一个房间布设强力怪物（额外伤害）

## 环境要求

| 依赖 | 版本 |
|---|---|
| Java | JDK 6 或更高 |
| Web 容器 | Tomcat 7+ / 任何 Java EE 6 兼容服务器 |
| IDE（可选） | MyEclipse / Eclipse IDE for Java EE |

## 快速开始

### 1. 部署到 Tomcat

将项目复制到 Tomcat 的 webapps 目录，启动 Tomcat 后访问 `http://localhost:8080/runGrid/`。

### 2. 在 MyEclipse / Eclipse 中运行

1. **File → Import → General → Existing Projects into Workspace**
2. 选择项目根目录
3. 右键项目 → **Run As → Run on Server**
4. 选择已配置的 Tomcat 服务器

> 注意：项目依赖 MyEclipse Generic Runtime 6.0 和 JSTL 1.2.1。
> 如果在其他 IDE 中打开，需要手动配置 Target Runtime 为你的 Web 容器。

## 项目结构

```
runGrid/
├── WebRoot/
│   ├── index.jsp              # 入口页面：初始化游戏状态
│   ├── room11.jsp ~ room33.jsp # 9 个房间页面（3x3 迷宫）
│   ├── win.jsp                # 胜利页面
│   ├── gameover.jsp           # 游戏结束页面
│   ├── META-INF/
│   │   └── MANIFEST.MF
│   └── WEB-INF/
│       ├── web.xml            # Web 部署描述符（Servlet 3.0）
│       └── classes/           # 编译输出目录
├── .classpath
├── .project
└── .gitignore
```

## 技术栈

- **前端/后端**：JSP + Java（无框架）
- **服务器**：Tomcat 7+ / Java EE 6
- **容器**：MyEclipse Generic Runtime 6.0
- **开发环境**：MyEclipse

## 房间地图

```
(1,1) → (1,2) → (1,3)
  ↓       ↓       ↓
(2,1) → (2,2) → (2,3)
  ↓       ↓       ↓
(3,1) → (3,2) → (3,3)
```

每个房间第一次进入时触发随机事件（获得钥匙或遭遇怪物），后续再次进入不会重复触发。

## 游戏状态参数

游戏状态通过 URL 参数在页面间传递：hp（生命值）、redKey/greenKey/blueKey（三色钥匙）、poison（中毒层数）、monsterRoom（怪物强化房间）。

## 彩蛋

项目页脚有一只小猫 ASCII art，以及作者留下的诸多吐槽 =w=

```
.  z z  . . /
/ᐠ > ˕ <マ
```
