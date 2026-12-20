# cc.weather

Omarchy 的天气栏位小工具 —— 在 bar 上显示温度 pill，点击可展开详细天气 popup。

![預覽](screenshots/overview.png)

## 功能

- **永远可见的 bar pill**：显示目前气温（如 `☁13°C`）。与 Omarchy 内建的
  `omarchy.weather` 不同，这个 pill 绝不会消失 —— 当位置无法解析或网路断线时，
  会变成警示色并显示 tooltip，而不是空掉。
- **三种天气符号**：bar 上温度左侧显示 ☼（晴天）/ ☁（阴天）/ ☂（雨天），
  依据 popup 使用的同一套天气代码判断。
- **详细 popup**（点击打开）：
  - 大天气图示 + 温度、地点，以及体感 / 风速 / 湿度统计列。
  - 左上角「更新时间」，显示这笔天气资料何时抓取。
  - 4 天预报（今天 / 明天 / 后天 / 大后天），每天含高低温、降雨机率（💧 %）
    与降雨量（mm）。

## 互动

| 按键  | 动作                       |
|-------|----------------------------|
| 左键  | 开关详细天气 popup         |
| 中键  | 立即重新抓取天气           |
| 右键  | 发送天气状态通知           |

## 安装

```sh
# 将插件加入并启用
omarchy plugin add https://github.com/copy0401/omarchy-weather.git --enable
```

> 若已开启内建的 `omarchy.weather`，请先停用它，避免 bar 上出现两个天气：
> `omarchy plugin disable omarchy.weather`

## 移除

```sh
omarchy plugin remove cc.weather --yes
```

## 天气资料来源

- **Open-Meteo**（`api.open-meteo.com`）：提供当前天气与每日预报
  （含降雨量、降雨机率），当位置座标已知时使用。
- **wttr.in**（`wttr.in`）：作为回退来源，并用于位置查询。
- **Open-Meteo 地理编码**（`geocoding-api.open-meteo.com`）：搜索城市名称。
- **geo.omarchy.org**：Omarchy 自己的网路 IP 定位服务。

设定位置与座标存放在插件的 `weather.json` 状态档案中（不会被 git 追踪）。
