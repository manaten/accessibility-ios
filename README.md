# iOS アクセシビリティ サンプルアプリ

書籍のiOS実践編向けに、アクセシビリティの「悪い例」と「良い例」を並べて体験・スクショできるサンプルアプリです。各デモ画面の上部にあるスイッチで、悪い例と良い例を切り替えられます。

SwiftUI 製の標準的な Xcode プロジェクト(`AccessibilityDemo.xcodeproj`)です。開いて Cmd + R で実行、Cmd + U でアクセシビリティの自動テストを実行できます。

## 必要なもの

- Mac(Apple Silicon / Intel どちらでも可)
- Xcode 16 以降(Mac App Store から無料でインストール。初回は時間がかかります)
- Apple Developer Program への加入は **不要**(シミュレータ実行は無料。実機実行も無料のApple IDだけでできます)

## 実行方法

1. このリポジトリをクローン(または ZIP でダウンロード)する
2. `AccessibilityDemo.xcodeproj` をダブルクリックすると Xcode が開く
3. ウィンドウ上部中央のデバイス選択から「iPhone 16」などのシミュレータを選ぶ
4. 左上の ▶(Run)ボタンを押す(ショートカット: Cmd + R)

初回はシミュレータの起動に数分かかることがあります。

### 実機(iPhone)で動かす場合

VoiceOver のデモは実機が必要です(シミュレータでは VoiceOver が動きません)。

1. iPhone を USB ケーブルで Mac につなぐ
2. Xcode のデバイス選択で自分の iPhone を選ぶ
3. 初回は署名エラーが出るので、左ペインで青いプロジェクトアイコンを選択 → TARGETS の `AccessibilityDemo` → 「Signing & Capabilities」タブで自分の Apple ID を追加し、Team に選ぶ
4. iPhone 側で「設定 > 一般 > VPNとデバイス管理」から開発者を信頼する

## 各デモ画面の内容

タブは本の章立てに合わせて「基本 / 視覚サポート / 身体・聴覚・認知 / 設定ステータス」で構成しています。

### 基本タブ(悪い例/良い例の切り替え)

| タブ | テーマ | 悪い例 | 良い例 |
|---|---|---|---|
| ラベル | アイコンボタンの読み上げ | ラベルなしで意味が伝わらない・状態が読まれない | `accessibilityLabel` / `accessibilityValue` で名前と状態を伝える。タップ領域も44ptに拡大 |
| グループ化 | リスト1行の読み上げ | タイトル・著者・日付・ボタンがバラバラに読まれる | `accessibilityElement(children: .combine)` で1要素にまとめ、いいねはカスタムアクションに |
| 文字サイズ | Dynamic Type 対応 | 固定フォントサイズ・固定高さ・1行制限で文字が切れる | テキストスタイル(`.body` など)を使い、高さ・行数を固定しない |
| 色 | 色だけに頼らない・コントラスト | 状態を丸の色だけで表現、低コントラストの注意書き | 色 + アイコンの形 + テキストで状態を表現、十分なコントラスト |

文字サイズの画面には画面内プレビュー用のサイズ選択を付けているので、OSの設定を変えなくても悪い例が崩れる様子をその場で見せられます。

### 基本タブ > VoiceOver応用

| デモ | 使用API | 内容 |
|---|---|---|
| ポストの読み上げ最適化 | `accessibilityLabel` の結合 / `accessibilityAction(named:)` / `accessibilityCustomContent`(AXCustomContentProvider相当) | SNSのポストセルの読み上げを「未対応 → すべて連結 → Custom Content API」の3段階で切り替えて比較 |
| 見出しジャンプ | `.accessibilityAddTraits(.isHeader)`(`accessibilityTraits = .header` 相当) | 横スクロールカルーセルが並ぶ画面で、ローターの「見出し」によるセクションジャンプを体験 |
| オーディオグラフ | `AXChartDescriptorRepresentable` + `.accessibilityChartDescriptor`(AXChart相当) | 棒グラフを音のピッチで「可聴化」。ローターの「オーディオグラフ」から再生 |

### 基本タブ > テスト

| 画面 | 内容 |
|---|---|
| 監査用サンプル画面 | 低コントラスト・小さいタップ領域・ラベルなし・固定フォントサイズをわざと仕込んだ画面。Accessibility Inspector の Audit や `performAccessibilityAudit` の題材 |
| UIテスト用サンプル | `accessibilityIdentifier` を付けた要素。`UITests/` のテストコードが検証する対象 |

### 視覚サポートタブ

| デモ | 使用API | 対応するOS設定(設定 > アクセシビリティ) |
|---|---|---|
| 太字テキスト | `isBoldTextEnabled` / `\.legibilityWeight` | 画面表示とテキストサイズ > 文字を太くする |
| カスタムフォントと Dynamic Type | `UIFontMetrics` / `Font.custom(_:size:relativeTo:)` | 画面表示とテキストサイズ > さらに大きな文字 |
| 透明度を下げる | `isReduceTransparencyEnabled` / `\.accessibilityReduceTransparency` | 画面表示とテキストサイズ > 透明度を下げる |
| ダークモードとコントラスト | `UIColor { traitCollection in ... }` の4通り色定義 | 画面表示とテキストサイズ > コントラストを上げる |
| カラー以外での区別 | `shouldDifferentiateWithoutColor` / `isGrayscaleEnabled` | 画面表示とテキストサイズ > カラー以外で区別 |
| 色の反転 | `accessibilityIgnoresInvertColors` | 画面表示とテキストサイズ > 色を反転(スマート) |
| 視差効果を減らす | `isReduceMotionEnabled` / `\.accessibilityReduceMotion` | 動作 > 視差効果を減らす |
| オン/オフラベル | `isOnOffSwitchLabelsEnabled` | 画面表示とテキストサイズ > オン/オフラベル |
| 読み上げ機能の検知 | `isSpeakSelectionEnabled` / `isSpeakScreenEnabled` | 読み上げコンテンツ |
| ズームへの通知 | `UIAccessibility.zoomFocusChanged` | ズーム(実機のみ) |

### 身体・聴覚・認知タブ

| デモ | 使用API | 対応するOS設定 |
|---|---|---|
| 音声コントロール | `accessibilityInputLabels`(複数の呼び名) | 音声コントロール(日本語は iOS 16 以降) |
| スイッチコントロールなどの検知 | `isSwitchControlRunning` / `isAssistiveTouchRunning` / `isShakeToUndoEnabled` | スイッチコントロール、タッチ |
| 字幕 | `isClosedCaptioningEnabled` | 標準字幕とバリアフリー字幕 |
| 補聴器とモノラルオーディオ | `hearingDevicePairedEar` / `isMonoAudioEnabled` | ヒアリングデバイス、オーディオ/ビジュアル |
| アクセスガイド | `isGuidedAccessEnabled` / `UIGuidedAccessRestrictionDelegate` | アクセスガイド(実機のみ) |

### 設定ステータスタブ

`UIAccessibility` の各プロパティ(約20項目)の現在値を一覧表示します。各 `〜DidChangeNotification` を購読しているため、設定アプリで切り替えるとリアルタイムに反映されます。「設定変更の検知」パターンそのもののデモであり、登壇・執筆時の説明にも使えます。

### 「オンの状態を再現する」トグルについて

OS設定を変えないと見た目が変わらないデモには、対応後の状態をアプリ内で再現するトグルを付けています。スクショを並べて撮りたいときや、実機が手元にないときに使ってください(実際の設定検知が本来の実装です)。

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

### 日本語のラベルが英語音声で読まれてしまう場合

VoiceOver は読み上げの音声(言語)を、画面上の文字ではなく**アプリが宣言している言語(`CFBundleDevelopmentRegion`)**から決めます。プロジェクトの開発言語が Xcode 初期値の `en` のままだと「英語のアプリ」と見なされ、日本語のラベルが英語音声で読まれてスキップされたり、英数字だけが読まれたりします。

このプロジェクトでは `project.pbxproj` の `developmentRegion = ja;` で日本語を宣言して対応済みです。自分のアプリで同じ現象が起きた場合は、開発言語を日本語にするか、日本語のローカライズを追加してください。「日本語だけのアプリなのに読み上げがおかしい」という定番のハマりどころで、実機で VoiceOver を使って初めて気づけるタイプの問題です。

## シミュレータでの確認(Accessibility Inspector)

シミュレータでは VoiceOver は使えませんが、Xcode 付属の **Accessibility Inspector** で読み上げ内容を確認できます。

1. Xcode メニュー「Xcode > Open Developer Tool > Accessibility Inspector」
2. 上部のターゲットをシミュレータに切り替える
3. 照準アイコン(Inspection Pointer)をオンにして、シミュレータ上の要素をクリックすると、Label / Value / Traits(VoiceOver が読み上げる内容)が表示される
4. 監査(Audit)タブの「Run Audit」で、コントラスト不足やタップ領域不足などの問題を自動検出できる — これ自体も書籍のネタになります
5. Settings タブでは、色の反転・透明度を下げる・視差効果を減らす・文字サイズなどを**シミュレータに対してその場で切り替え**られます。視覚サポート系デモの動作確認に便利です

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

## 自動テスト(UITests フォルダ)

`accessibilityIdentifier` を使った要素検証テストと、`performAccessibilityAudit` による監査の自動実行テストを `UITests/` に用意しています。**プロジェクトを開いて Cmd + U を押すだけ**で実行できます(iOS 17 以降のシミュレータが必要)。監査テストは、わざと問題を仕込んだ「監査サンプル」画面を検査するため**失敗するのが正常**です。詳細は [UITests/README.md](UITests/README.md) を参照してください。

## 参考リンク

- [Human Interface Guidelines - Accessibility(Apple)](https://developer.apple.com/design/human-interface-guidelines/accessibility)
- [Accessibility - SwiftUI(Apple Developer Documentation)](https://developer.apple.com/documentation/swiftui/accessibility)
- [Accessibility Inspector(Apple Developer Documentation)](https://developer.apple.com/documentation/accessibility/accessibility-inspector)
