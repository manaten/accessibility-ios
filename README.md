# iOS アクセシビリティ サンプルアプリ

書籍のiOS実践編向けに、アクセシビリティの「悪い例」と「良い例」を並べて体験・スクショできるサンプルアプリです。各デモ画面の上部にあるスイッチで、悪い例と良い例を切り替えられます。

SwiftUI 製の App Playground 形式(`AccessibilityDemo.swiftpm`)なので、証明書や複雑なプロジェクト設定なしで、Xcode で開いてすぐ実行できます。

## 必要なもの

- Mac(Apple Silicon / Intel どちらでも可)
- Xcode 15 以降(Mac App Store から無料でインストール。初回は時間がかかります)
- Apple Developer Program への加入は **不要**(シミュレータ実行は無料。実機実行も無料のApple IDだけでできます)

## 実行方法

1. このリポジトリをクローン(または ZIP でダウンロード)する
2. `AccessibilityDemo.swiftpm` をダブルクリックすると Xcode が開く
3. ウィンドウ上部中央のデバイス選択から「iPhone 16」などのシミュレータを選ぶ
4. 左上の ▶(Run)ボタンを押す(ショートカット: Cmd + R)

初回はシミュレータの起動に数分かかることがあります。

### 実機(iPhone)で動かす場合

VoiceOver のデモは実機が必要です(シミュレータでは VoiceOver が動きません)。

1. iPhone を USB ケーブルで Mac につなぐ
2. Xcode のデバイス選択で自分の iPhone を選ぶ
3. 初回は署名エラーが出るので、プロジェクト設定(左ペインで `AccessibilityDemo` を選択)の Signing で自分の Apple ID を追加し、Team に選ぶ
4. iPhone 側で「設定 > 一般 > VPNとデバイス管理」から開発者を信頼する

## 各デモ画面の内容

| タブ | テーマ | 悪い例 | 良い例 |
|---|---|---|---|
| ラベル | アイコンボタンの読み上げ | ラベルなしで意味が伝わらない・状態が読まれない | `accessibilityLabel` / `accessibilityValue` で名前と状態を伝える。タップ領域も44ptに拡大 |
| グループ化 | リスト1行の読み上げ | タイトル・著者・日付・ボタンがバラバラに読まれる | `accessibilityElement(children: .combine)` で1要素にまとめ、いいねはカスタムアクションに |
| 文字サイズ | Dynamic Type 対応 | 固定フォントサイズ・固定高さ・1行制限で文字が切れる | テキストスタイル(`.body` など)を使い、高さ・行数を固定しない |
| 色 | 色だけに頼らない・コントラスト | 状態を丸の色だけで表現、低コントラストの注意書き | 色 + アイコンの形 + テキストで状態を表現、十分なコントラスト |

文字サイズのタブには画面内プレビュー用のサイズ選択を付けているので、OSの設定を変えなくても悪い例が崩れる様子をその場で見せられます。

## VoiceOver でデモする(実機)

1. 「設定 > アクセシビリティ > VoiceOver」でオンにする
2. 基本操作
   - **右スワイプ / 左スワイプ**: 次 / 前の要素へ移動
   - **ダブルタップ**: 選択中の要素を実行
   - **3本指スワイプ**: スクロール
   - **上下スワイプ**: カスタムアクションなどの選択(ローター)
3. おすすめ設定
   - 「設定 > アクセシビリティ > ショートカット」で VoiceOver を選ぶと、**サイドボタン3回押し**でオン/オフを切り替えられます。デモ中の行き来に必須級です。
   - 「設定 > アクセシビリティ > VoiceOver > キャプションパネル」をオンにすると、**読み上げ内容が画面下部に文字で表示**されます。書籍のスクショで「何と読み上げられるか」を見せるのに便利です。

## シミュレータでの確認(Accessibility Inspector)

シミュレータでは VoiceOver は使えませんが、Xcode 付属の **Accessibility Inspector** で読み上げ内容を確認できます。

1. Xcode メニュー「Xcode > Open Developer Tool > Accessibility Inspector」
2. 上部のターゲットをシミュレータに切り替える
3. 照準アイコン(Inspection Pointer)をオンにして、シミュレータ上の要素をクリックすると、Label / Value / Traits(VoiceOver が読み上げる内容)が表示される
4. 監査(Audit)タブの「Run Audit」で、コントラスト不足やタップ領域不足などの問題を自動検出できる — これ自体も書籍のネタになります

## 文字サイズ(Dynamic Type)の変え方

- **アプリ内**: 「文字サイズ」タブのプレビュー機能でその場で変更(デモに便利)
- **実機**: 設定 > アクセシビリティ > 画面表示とテキストサイズ > さらに大きな文字
- **シミュレータ**: 設定アプリから同様に変更できるほか、Xcode 実行中なら下部デバッグバーの「Environment Overrides」(スライダーのアイコン)から Dynamic Type を変更できます

## スクリーンショットの撮り方

- **シミュレータ**: `Cmd + S` でデスクトップに PNG が保存されます
- **実機**: サイドボタン + 音量アップを同時押し
- 書籍用にステータスバーを整える(時刻 9:41・電池満タンなど)には、シミュレータ起動中にターミナルで:

```sh
xcrun simctl status_bar booted override --time "9:41" --batteryState charged --batteryLevel 100 --cellularBars 4
```

元に戻すには `xcrun simctl status_bar booted clear` を実行します。

## 参考リンク

- [Human Interface Guidelines - Accessibility(Apple)](https://developer.apple.com/design/human-interface-guidelines/accessibility)
- [Accessibility - SwiftUI(Apple Developer Documentation)](https://developer.apple.com/documentation/swiftui/accessibility)
- [Accessibility Inspector(Apple Developer Documentation)](https://developer.apple.com/documentation/accessibility/accessibility-inspector)
