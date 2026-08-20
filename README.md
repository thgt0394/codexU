# codexU — 台灣繁體中文版

> 這是 [`shanggqm/codexU`](https://github.com/shanggqm/codexU) 的台灣繁體中文 fork。  
> 核心功能、Quota／Token 計算、Codex／Claude Code 資料讀取方式都沿用上游；這個版本主要調整 **macOS 介面、台灣用語、繁中 Locale、說明文件與更新來源**。

![codexU AI 領導力](docs/screenshot-v1.2.0-ai-leadership.png)

## 先用一句話說明

**codexU 是放在 Mac 選單列上的 Codex／Claude Code 使用狀況儀表板。**

它讓你不用一直打開 Codex、終端機或網頁，就能看到：

- Codex 5 小時、7 天與月額度還剩多少。
- 額度什麼時候重置。
- 今天、最近 7 天、本月與累計用了多少 token。
- Input、Cached Input、Output、Reasoning Token 的分布。
- 哪些專案、模型、工具與 Skill 用量最高。
- 今天有哪些 Codex／Claude Code 任務與對話紀錄。
- 最近 28 天不同模型與推理強度的實際執行速度。
- 你同時調度多少 AI Agent，以及所謂的「AI 領導力」指標。

它的定位比較像 **本機 AI 開發工作台的監控儀表板**，不是另一個 AI Agent。

---

## 這個繁中版改了什麼？

這個 fork 目前以 **macOS** 為主要範圍。

| 項目 | 原版 | 台灣繁中版 |
| --- | --- | --- |
| 中文介面 | 簡體中文 | 台灣繁體中文 |
| 系統語系 | `zh_CN` | `zh_TW` |
| 用語 | 设置、项目、数据、状态栏… | 設定、專案、資料、選單列… |
| AI 等級名稱 | 帶有較多中國網路用語 | 改成較容易理解的台灣用語 |
| README | 原作者中文說明 | 重新整理成台灣使用者版本 |
| 自動更新來源 | `shanggqm/codexU` | `thgt0394/codexU` 繁中 fork |
| 核心資料／計算邏輯 | 上游原版 | **不變** |

繁中版不是單純把「简体字」換成「繁體字」，還會做台灣常用詞調整，例如：

- 设置 → **設定**
- 项目 → **專案**
- 数据 → **資料**
- 状态栏／菜单栏 → **選單列**
- 刷新 → **重新整理**
- 鼠标 → **滑鼠**
- 文件／文件夹 → **檔案／資料夾**
- 用户／账户 → **使用者／帳號**
- 快捷键 → **快速鍵**
- 当前 → **目前**
- 后台运行 → **背景執行**

> Windows 版本目前仍維持上游實作；這個 fork 的繁中建置流程先專注在 macOS。

---

## 最常看的三件事

### 1. Quota：你的 Codex 額度還剩多少

codexU 會從 Codex 本身提供的 account／rate limit 資料讀取額度，例如：

- **5 小時額度**
- **7 天額度**
- **月額度**（帳號有提供時）
- **重置時間**

你可以把選單列切成顯示「已使用」或「剩餘」。

這裡的百分比是 **Codex 帳號實際回傳的額度狀態**，不是 codexU 自己猜出來的 token 上限。

### 2. Token：你實際用了多少模型運算量

codexU 會讀取 Mac 上既有的 Codex 紀錄，整理：

- Input tokens
- Cached input tokens
- Output tokens
- Reasoning tokens
- 今日／7 天／本月／累計用量
- 每個模型與專案的使用量

**Quota 與 Token 是兩件不同的事。**

Quota 告訴你「帳號目前還能用多少」；Token 告訴你「你已經實際用了多少模型運算量」。

### 3. 今天的工作狀況

主畫面會整理 Codex 與 Claude Code 的本機任務狀態，讓你快速知道：

- 最近有哪些工作。
- 哪些可能還需要繼續。
- 哪些是排程／Automation。
- 哪些已經在今天封存。
- 是否有需要你回答或處理的任務。

這些狀態以本機可確認的資料為準；codexU 不會因為「最近有活動」就硬說某個工作仍在執行，也不會把封存直接解讀成成功完成。

---

## 選單列怎麼看？

codexU 可以常駐在 macOS 選單列，提供三種密度：

### 精簡

只保留最重要的額度環，最省空間。

### 經典

用進度環加數字顯示額度，資訊量與空間取得平衡。

### 完整

顯示完整標籤、百分比、進度條與重置倒數，資訊最多。

你可以在 **設定 → 選單列** 裡調整：

- 顯示 5 小時／7 天／月額度。
- 顯示今日 token。
- 顯示已使用或剩餘額度。
- 是否顯示重置倒數。
- 顯示密度。

---

## 用量趨勢是什麼？

### 半年熱力圖

類似 GitHub contribution graph，用深淺表示每天 token 用量，讓你一眼看到哪些天 Codex 用得特別多。

### 模型用量趨勢

如果本機紀錄可以辨識模型，codexU 會把不同模型拆開，顯示最近 30／60／90／180 天的使用變化。

你可以用兩種方式看縱軸：

- **Token**：實際使用量。
- **API 等值估算**：如果同樣 token 走 OpenAI API，大約相當於多少費用。

這個金額只是 **API 等值估算**，不是你的 ChatGPT 帳單，也不是 OpenAI 會退給你的錢。

---

## 「API 等值使用進度」是什麼？

上游原版把這個概念稱作「羊毛進度」。在這個繁中版，我們改用比較容易理解的說法：**API 等值使用進度**。

它會把本機讀到的：

- 一般 Input
- Cache write
- Cached input
- Output

依照對應模型的 API 單價換算成一個參考金額。

用途是回答：

> 「如果我這些 Codex 用量全部改走 API，理論上大約值多少？」

請注意：

- 它不是發票。
- 它不是實際帳單。
- 它不是訂閱退款金額。
- 某些沒有正式價格的模型會採參考模型估算，畫面會標示約值。

---

## AI 領導力是什麼？

這不是 OpenAI 官方評分，而是 codexU 自己設計的一套 **本機 AI 工作方式指標**。

它想衡量的不是「誰燒最多 token」，而是：

- 你同時管理多少 Agent。
- 有多少 AI 工作可以平行進行。
- 是否會把工作委派給 sub-agent。
- AI 自主執行的比例與時間。
- 是否同時跨多個專案運作。

分數範圍是 0–100。繁中版把原本較像中國網路梗的等級名稱改成：

| 等級 | 繁中版名稱 |
| --- | --- |
| L1 | AI 新手 |
| L2 | AI 協作主管 |
| L3 | 多 Agent 隊長 |
| L4 | AI 團隊主管 |
| L5 | AI 指揮官 |
| L6 | AI 超級個體 |
| L7 | AI 協作大師 |

這個分數適合拿來觀察自己的工作方式是否逐漸從「單次問答」變成「同時調度多個 AI 工作單位」，不應該當成生產力 KPI 或人員績效分數。

---

## 模型推理效能圖怎麼看？

codexU v1.3.0 會從最近 28 天本機 Codex rollout 中整理完整模型呼叫，依照「模型 × 推理強度」比較：

- 平均完整呼叫時間
- P50
- P90
- 有效輸出速度
- Reasoning token 占比
- 呼叫次數

### P50

可以簡單理解成「一般情況下，大約有一半的呼叫比這個時間快、一半比這個時間慢」。

### P90

用來看比較慢的尾端體驗；大約 90% 的呼叫會在這個時間內完成。

### 有效輸出速度

用輸出 token ÷ 完整呼叫時間計算，適合拿來比較不同模型／推理強度的實際體感。

它**不是** TTFT，也不是單純的可見文字解碼 TPS，所以不要直接拿它跟其他 benchmark 的 TPS 數字硬比。

---

## 專案排行、Tools、Skills

codexU 也會從本機紀錄整理：

### 專案排行

看哪些工作目錄／專案用了最多 token，以及最近活躍時間。

### Tool 使用

統計 Codex 呼叫過哪些工具，以及大致的呼叫次數。

### Skill 使用

整理 Skill 載入次數、涉及多少對話，以及靜態大小／token 估算等資訊。

這些功能主要是讓你知道：

> 「我的 AI 開發工作量到底集中在哪裡？」

---

## Claude Code 支援到什麼程度？

codexU 可以一起整理 Claude Code 的本機資料，包括：

- 歷史 token 用量
- 最近 7 天趨勢
- 專案排行
- Tool／Skill 使用
- 本機 task 狀態

Claude Code 的額度來源與 Codex 不同，因此部分 Quota 資訊需要本機 statusLine snapshot；沒有 snapshot 時，codexU 會直接標示資料不可用，而不是自己猜數字。

---

## 會不會額外消耗 Token？

**一般監控本身不會額外叫模型推理，因此不會因為開著 codexU 就一直消耗模型 token。**

codexU 主要做兩類事情：

1. 讀取你 Mac 上已經存在的 Codex／Claude Code 本機紀錄。
2. 透過 Codex app-server 讀取帳號與 Rate Limit 狀態。

它是在「讀你已經產生的使用紀錄」，不是另外送 prompt 給模型分析。

模型推理效能、AI 領導力、專案排行等，也都是在本機做統計。

---

## 會不會很吃 Mac 資源？

codexU 是 Swift／SwiftUI 原生 macOS App，不是 Electron App。

平常只留在選單列時，主要成本是少量常駐記憶體與定期讀取；比較明顯的 CPU／SSD I/O 通常發生在重新整理、掃描大量歷史 rollout 或重建統計快取時。

程式本身有針對以下問題做限制：

- app-server buffer 上限
- 分塊讀取
- cache 上限與淘汰
- request timeout
- observer／event monitor 清理
- 重複 Timer 的生命週期
- 長時間 memory growth soak test

因此目前沒有看到「為了監控而常態大量吃 CPU」的設計。不過如果你的 `~/.codex/` 已累積非常大的歷史資料，第一次完整整理仍可能比平常耗資源。

---

## 隱私與資料來源

codexU 的核心設計是 **Local-first**。

### Codex

主要讀取：

```text
~/.codex/state_5.sqlite
~/.codex/sessions/**/rollout-*.jsonl
~/.codex/archived_sessions/*.jsonl
~/.codex/automations/**/automation.toml
```

帳號與 Quota 則透過 Codex app-server 的 read-only 資料取得。

### Claude Code

需要時會讀取：

```text
~/.claude/projects/**/*.jsonl
~/.claude/tasks/**/*.json
```

### 刻意不做的事情

- 不需要把你的 prompt 上傳到 codexU 自己的伺服器。
- 不靠另一個 AI 模型來分析你的使用紀錄。
- 不應把本機 thread、路徑、usage 等資料傳到第三方分析服務。

> GitHub 版本檢查本身會連到 GitHub API；這和 AI usage 資料上傳是不同的事情。

---

## 第一次安裝

### 系統需求

- macOS 13 或更新版本。
- Mac 上已有 Codex。
- 如果要看 Quota，需要 Codex 已登入可用帳號。
- 至少使用過一次 Codex，讓本機資料庫存在。
- Claude Code 為選用功能，不是必要條件。

### 下載哪個版本？

Apple Silicon（M1／M2／M3／M4／後續 Apple Silicon）請下載：

```text
codexU-<版本>-mac-arm64.dmg
```

Intel Mac 請下載：

```text
codexU-<版本>-mac-x86_64.dmg
```

### 安裝方式

1. 開啟 DMG。
2. 把 `codexU.app` 拖到「應用程式」。
3. 從「應用程式」開啟 codexU。

這個 fork 的自建套件使用 repository 既有的 ad-hoc 簽署流程，沒有 Apple Developer ID 公證。因此第一次開啟時，macOS 可能會擋住。

遇到這種情況：

1. 開啟 **系統設定 → 隱私權與安全性**。
2. 找到 codexU 的安全性提示。
3. 選擇 **仍要打開**。
4. 再確認一次即可。

---

## 快速鍵

預設：

```text
Command + U
```

用來顯示或隱藏主視窗。

也可以到 **設定 → 視窗 → 快速鍵** 自訂。

錄製新快速鍵時：

- Backspace：清除。
- Esc：取消。

---

## 繁中版怎麼建置？

一般使用者不需要自行建置，直接下載 GitHub Actions 產生的 DMG 即可。

如果你是開發者，繁中版的完整驗證打包指令是：

```sh
bash scripts/build-zh-tw-artifacts.sh
```

它會：

1. 建立暫存工作目錄。
2. 把 macOS source 與 Palette 中文轉成台灣繁中。
3. 使用 `zh_TW` Locale。
4. 將更新來源切到這個繁中 fork。
5. 執行上游原本的 memory risk、相容性與 self-test。
6. 分別產生 Apple Silicon 與 Intel DMG。
7. 驗證 DMG、架構、codesign 與 SHA-256。
8. 把最後成品放到 `dist/`。

Intel 交叉編譯目標仍沿用上游相容性基準：

```sh
TARGET_TRIPLE="x86_64-apple-macos13.0"
```

成品例如：

```text
dist/codexU-1.3.0-tw01-mac-arm64.dmg
dist/codexU-1.3.0-tw01-mac-arm64.dmg.sha256
dist/codexU-1.3.0-tw01-mac-x86_64.dmg
dist/codexU-1.3.0-tw01-mac-x86_64.dmg.sha256
```

這種「建置時繁中化」的做法，是為了盡量減少和上游 source 的衝突，讓之後同步原作者新版比較容易。

---

## 版本與更新

本 fork 的繁中版本使用像這樣的版本號：

```text
1.3.0-tw01
```

App 內的「檢查更新」會查看：

```text
thgt0394/codexU
```

不會直接把你帶回原作者的簡中安裝檔。

如果要追蹤原始專案的新功能與開發進度，請看上游：

- [`shanggqm/codexU`](https://github.com/shanggqm/codexU)

---

## 這個 fork 有沒有改 Codex 的核心行為？

**沒有。**

本次繁中化刻意不更動：

- Codex app-server 呼叫方式
- Quota 分類與計算
- Token parser
- SQLite／JSONL 資料讀取
- Claude Code provider
- 專案／Tool／Skill 聚合邏輯
- AI 領導力公式
- 模型推理效能公式
- cache／memory safety 邏輯

主要改的是「你看到的中文」與繁中版建置／更新來源。

---

## 原作者與授權

原始專案：[`shanggqm/codexU`](https://github.com/shanggqm/codexU)  
原始專案與本 fork 均依 repository 內的 **MIT License** 使用與修改。

這個繁中 fork 保留原作者的設計、功能與程式碼貢獻；台灣繁中化是在其開源基礎上延伸。

[English upstream README](README.en.md)
