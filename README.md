# cc.weather

Omarchy 的天氣欄位小工具 —— 在 bar 上顯示目前溫度，點擊可展開詳細天氣面板。

![預覽](screenshots/overview.png)

## 功能

- **永遠顯示的 bar pill**：顯示目前氣溫（例如 `☁13°C`）。與 Omarchy 內建的
  `omarchy.weather` 不同，這個 pill 絕不會消失 —— 當位置無法解析或網路斷線時，
  會變成警示色並顯示 tooltip，而不是讓欄位空白。
- **三種天氣符號**：在溫度的左側顯示 ☼（晴天）/ ☁（陰天）/ ☂（雨天），
  與面板使用同一套天氣代碼判斷。
- **詳細面板**（點擊開啟）：
  - 大型天氣圖示 + 溫度、地點，以及體感 / 風速 / 濕度統計。
  - 左上角顯示「更新時間」，標明這筆天氣資料是幾點抓取的。
  - 4 天預報（今天 / 明天 / 後天 / 大後天），每天含最高/最低溫、
    降雨機率（💧 %）與降雨量（mm）。

## 互動方式

| 按鍵 | 動作                       |
|------|----------------------------|
| 左鍵 | 開啟或關閉天氣面板         |
| 中鍵 | 立即重新抓取天氣           |
| 右鍵 | 發送天氣狀態通知           |

## 安裝

```sh
# 加入並啟用這個外掛
omarchy plugin add https://github.com/copy0401/omarchy-weather.git --enable
```

> 若已啟用內建的 `omarchy.weather`，請先停用它，避免 bar 上同時出現兩個天氣：
> `omarchy plugin disable omarchy.weather`

## 移除

```sh
omarchy plugin remove cc.weather --yes
```

## 天氣資料來源

- **Open-Meteo**（`api.open-meteo.com`）：提供目前天氣與每日預報
  （含降雨量、降雨機率），在已知座標時使用。
- **wttr.in**（`wttr.in`）：做為備援來源，並用於位置查詢。
- **Open-Meteo 地理編碼**（`geocoding-api.open-meteo.com`）：搜尋城市名稱。
- **geo.omarchy.org**：Omarchy 自己的網路 IP 定位服務。

設定位置與座標存放在外掛的 `weather.json` 狀態檔案中（不會被 git 追蹤）。
