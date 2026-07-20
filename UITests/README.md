# アクセシビリティUIテスト

書籍で紹介されている2種類の自動テストの実装です。

| ファイル | 内容 |
|---|---|
| `AccessibilityDemoUITests.swift` | `accessibilityIdentifier` で要素を取得し、タップ領域が44pt以上であることとラベルの内容を検証 |
| `AccessibilityAuditUITests.swift` | `performAccessibilityAudit` で Accessibility Inspector と同じ監査を自動実行(カテゴリ指定・誤検知の無視の例も含む) |

## なぜ別フォルダにあるのか

デモアプリは App Playground 形式(`AccessibilityDemo.swiftpm`)で、この形式は**テストターゲットを持てません**。そこでテストは「別のXcodeプロジェクトのUIテストから、シミュレータにインストール済みのデモアプリを `bundleIdentifier` 指定で起動する」方式にしています。UIテストは対象アプリのソースコードを必要としないため、この方式で問題なく動きます。

## 実行手順

1. **デモアプリをシミュレータにインストールする**
   `AccessibilityDemo.swiftpm` を Xcode で開き、使いたいシミュレータ(例: iPhone 16)で一度 Run(Cmd + R)します。これでアプリがシミュレータにインストールされます。

2. **テスト用のXcodeプロジェクトを作る**(初回のみ)
   - Xcode で File > New > Project… > iOS > App を選択
   - Product Name は任意(例: `AccessibilityDemoTests`)、**「Include Tests」にチェック**を入れて、リポジトリ外の適当な場所に作成
   - このプロジェクトのアプリ本体はダミーで、UIテストの「入れ物」としてだけ使います

3. **テストファイルを差し替える**
   生成されたプロジェクトの `〜UITests` フォルダ内のファイルを削除し、このフォルダの2つの `.swift` ファイルをドラッグ&ドロップで UITests ターゲットに追加します。

4. **テストを実行する**
   手順1と**同じシミュレータ**を選択して Cmd + U(または Test navigator から個別実行)。

## 注意

- `performAccessibilityAudit` は **Xcode 15 / iOS 17 シミュレータ以降**で利用できます。
- `AccessibilityAuditUITests` の1つ目のテストは、わざと問題を仕込んだ「監査サンプル」画面を監査するため、**失敗するのが正常**です(監査が問題を検出できることの確認)。書籍のスクショには、このテスト失敗時に Xcode が問題箇所を指摘してくれる様子が使えます。
- 2つ目のテストは「コントラストが低いテキスト」の検出を誤検知として無視する例です(それ以外の問題で引き続き失敗します)。
- デモアプリの bundle identifier は `com.example.accessibility-demo` です(`AccessibilityDemo.swiftpm/Package.swift` で定義)。変更した場合はテスト側も合わせてください。
