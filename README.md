# 貓咪和室 Neko Tatami

一個日式榻榻米房間主題的像素風互動網站。玩家可以放置飼料，吸引不同毛色的貓咪來訪並收集圖鑑。

## 網站功能
- 像素風日式和室：障子門、床之間、榻榻米、矮桌與坐墊。
- 12 種不同毛色的貓咪，每隻都有自己的名字。
- 點擊和室地板，或按右側「放下飼料」，就會消耗 1 份飼料並吸引貓咪。
- 每 60 秒免費增加 1 份飼料，最多 99 份。
- 飼料數量、已遇見的貓咪會存在瀏覽器 localStorage，重新整理後仍會保留。
- 貓咪圖鑑會記錄遇見過的種類；貓咪在房間停留一段時間後會離開。

## 如何在 Windows 開啟
1. 解壓縮 ZIP。
2. 打開 `index.html`，用 Chrome 或 Edge 開啟即可遊玩。
3. 不需要安裝 Node.js，也不需要 VS Code。

## 四個檔案
- `index.html`：網站畫面、像素風場景、互動與遊戲邏輯。
- `supabase_schema.sql`：Supabase 資料表與 Row Level Security 權限政策。
- `neko_config.json`：網站名稱、飼料規則、貓咪名單與儲存設定。
- `README.md`：功能與操作說明。

## Supabase（選用）
本版本先使用瀏覽器 localStorage，無須帳號即可遊玩。若課程要求使用 Supabase：
1. 建立 Supabase 專案。
2. 進入 SQL Editor。
3. 開啟 `supabase_schema.sql`，全選複製後貼到 SQL Editor，按 Run。
4. 成功執行後，可在 Table Editor 查看 `neko_players` 與 `neko_cat_collection`。
5. 此 SQL 已開啟 RLS，玩家只能讀寫自己的進度。

注意：目前網站尚未連接 Supabase 登入與雲端同步；SQL 是後續擴充用的資料庫結構。請勿將 `service_role` 金鑰放進前端網站。

## GitHub / Vercel 部署
依照課堂簡報的流程，可將網站檔案上傳至 GitHub，再於 Vercel 匯入 GitHub 專案部署。這個純 HTML 網站不需要額外 Build Command；部署根目錄即可。
