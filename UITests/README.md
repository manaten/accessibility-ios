# アクセシビリティUIテスト

書籍で紹介されている2種類の自動テストの実装です。

| ファイル | 内容 |
|---|---|
| `AccessibilityDemoUITests.swift` | `accessibilityIdentifier` で要素を取得し、タップ領域が44pt以上であることとラベルの内容を検証 |
| `AccessibilityAuditUITests.swift` | `performAccessibilityAudit` で Accessibility Inspector と同じ監査を自動実行(カテゴリ指定・誤検知の無視の例も含む) |

## 実行方法

1. リポジトリ直下の `AccessibilityDemo.xcodeproj` を Xcode で開く
2. 上部のデバイス選択で iOS 17 以降のシミュレータ(例: iPhone 16)を選ぶ
3. **Cmd + U** で全テストを実行

個別に実行したい場合は、Test navigator(Cmd + 6)でテスト名の横に出る ▶ を押すか、テストコード左端の菱形マークをクリックします。

## 期待される結果

- `AccessibilityDemoUITests`(要素検証): **成功します**
- `AccessibilityAuditUITests` の2つ: **失敗するのが正常です**。監査対象の「監査サンプル」画面にはわざと問題を仕込んであるため、失敗ログに検出された問題(コントラスト不足・タップ領域不足など)が表示されます。「自動監査が問題を検出してくれる」様子そのものが書籍のスクショに使えます
  - 2つ目のテストは「コントラストが低いテキスト」の検出だけを誤検知として無視する例です(他の問題で引き続き失敗します)

自分のアプリに導入する場合は、監査が通る状態を保つことでアクセシビリティのリグレッションをCIで検知できます。

## 注意

- `performAccessibilityAudit` は **Xcode 15 / iOS 17 シミュレータ以降**が必要です(UIテストターゲットの Deployment Target は iOS 17.0 に設定済み)
- テストは同じプロジェクト内のアプリターゲット(`AccessibilityDemo`)を自動的にビルド・起動します。事前の手動インストールは不要です
