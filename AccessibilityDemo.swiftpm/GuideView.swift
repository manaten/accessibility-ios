import SwiftUI

// アプリの使い方とデモの手順をまとめた画面
struct GuideView: View {
    var body: some View {
        List {
            Section("このアプリについて") {
                Text("iOSアクセシビリティの「悪い例」と「良い例」を並べて体験できるサンプルアプリです。各タブの画面上部にあるスイッチで例を切り替えられます。")
            }

            Section("VoiceOverでデモするには") {
                VStack(alignment: .leading, spacing: 8) {
                    Text("1. 実機の「設定 > アクセシビリティ > VoiceOver」でオンにする")
                    Text("2. 右スワイプで次の要素、左スワイプで前の要素へ移動")
                    Text("3. ダブルタップで選択中の要素を実行")
                    Text("4. 「設定 > アクセシビリティ > ショートカット」でVoiceOverを選ぶと、サイドボタン3回押しでオン/オフできて便利")
                }
                .font(.callout)
            }

            Section("シミュレータで確認する場合") {
                Text("シミュレータではVoiceOverは動きません。Xcodeのメニュー「Xcode > Open Developer Tool > Accessibility Inspector」を使うと、読み上げ内容の確認と問題の自動監査ができます。")
                    .font(.callout)
            }

            Section("各タブの内容") {
                VStack(alignment: .leading, spacing: 8) {
                    Text("ラベル:アイコンボタンの読み上げとタップ領域")
                    Text("グループ化:リスト項目のまとめ読みとカスタムアクション")
                    Text("文字サイズ:Dynamic Type(文字サイズ変更)への対応")
                    Text("色:色だけに頼らない情報伝達とコントラスト")
                }
                .font(.callout)
            }
        }
        .navigationTitle("はじめに")
    }
}
