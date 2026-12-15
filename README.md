# Double-Sided LCC Compensation Inductor & Capacitor Array Designer

Double-Sided LCC (DS-LCC) 無線電力伝送（WPT）共振回路の補償インダクタ ($L_{\text{pc}}, L_{\text{sc}}$)・ZVSチューニング ($\Delta C_{\text{st}}$)・各共振キャパシタ ($C_{\text{pc}}, C_{\text{pt}}, C_{\text{st}}, C_{\text{sc}}$) の直並列アレイ設計およびリアルタイム電圧・電流波形解析を行う Web アプリです。

- **公開URL (GitHub Pages)**: https://takachikasan.github.io/dslcc-capacitor-designer/

## 主な機能
1. **Double-Sided LCC 回路設計・複素AC解析**
   - Li et al. (*IEEE Trans. Veh. Technol.*, Vol. 64, No. 6, 2015) に基づく補償インダクタ $L_{\text{pc}}, L_{\text{sc}}$ の自動設計（$P_{\max}$ 指定）または直接入力
   - ZVS チューニング（$\Delta L_{e2}, \Delta C_{\text{st}}$）および最小ターンオフ電流 $I_{\text{OFF}}$ の算出
   - 4メッシュ複素回路方程式による各キャパシタ電流・電圧・$I_{\text{pt}}, I_{\text{st}}, v_{C\text{pt}}, v_{C\text{st}}, I_{\text{p\_dc}}, I_{\text{s\_dc}}$ の算出（実設計バンク容量による離調解析対応）
2. **リアルタイム電圧・電流波形（1〜15次奇数調波重ね合わせ）**
   - $v_{\text{p}}/i_{\text{p}}$（ZVSターンオフ電流マーカー付き）、$v_{\text{s}}/i_{\text{s}}$、$v_{C\text{pt}}/I_{\text{pt}}$、$v_{C\text{st}}/I_{\text{st}}$、全4キャパシタ波形、主コイル電流比較
3. **TDK 630V C0G MLCC 3品種対応の直並列アレイ自動最適化**
   - `CGA9Q1C0G2J104J280KC` (100 nF / 5750 / 630 VDC / C0G / ±5%)
   - `C4532C0G2J473J320KA` (47 nF / 4532 / 630 VDC / C0G / ±5%)
   - `C3225C0G2J223J230AA` (22 nF / 3225 / 630 VDC / C0G / ±5%)
   - バンク別直並列上限（$C_{\text{pc}}, C_{\text{sc}}$: 最大 6直×10並、$C_{\text{pt}}, C_{\text{st}}$: 最大 6直×8並）および耐圧・電流上限を考慮した単一品種／混在自動最適化
   - 3品種別 BOM の自動集計・CSV/JSON 書き出し
4. **入力履歴・自動保持**
   - 最終入力値および設計履歴（最大40件）をブラウザに自動保存し、ワンクリックで復元可能

## ローカル実行方法
- `index.html` をブラウザで直接開くか、`start_webapp.bat` を実行すると `http://localhost:8765/` で起動します。
