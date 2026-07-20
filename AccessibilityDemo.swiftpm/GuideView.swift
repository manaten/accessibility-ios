import SwiftUI

// アプリの使い方とデモの手順をまとめた画面
struct GuideView: View {
    var body: some View {
        List {
            Section("このアプリについて") {
                Text("iOSアクセシビリティの「悪い例」と「良い例」、そして各アクセシビリティ設定への対応を体験できるサンプルアプリです。多くの画面に「オンの状態を再現する」トグルがあり、OS設定を変えなくても対応後の見た目を確認・スクショできます。")
            }

            Section("各タブの内容") {
                VStack(alignment: .leading, spacing: 8) {
                    Text("基本:ラベル・グループ化・文字サイズ・色の基礎デモに加え、ポストの読み上げ最適化・見出しジャンプ・オーディオグラフなどのVoiceOver応用と、監査・UIテスト用のサンプル画面")
                    Text("視覚:太字テキスト、カスタムフォント、透明度、コントラスト、色の反転、視差効果、読み上げなど")
                    Text("身体・聴覚・認知:音声コントロール、スイッチコントロール、字幕、補聴器、アクセスガイド")
                    Text("ステータス:全アクセシビリティ設定の現在値をリアルタイム表示")
                }
                .font(.callout)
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
                Text("シミュレータではVoiceOverは動きません。Xcodeのメニュー「Xcode > Open Developer Tool > Accessibility Inspector」を使うと、読み上げ内容の確認と問題の自動監査ができます。InspectorのSettingsタブからは、色の反転・透明度・視差効果・文字サイズなどをシミュレータに対してその場で切り替えられるので、各デモの動作確認にも便利です。")
                    .font(.callout)
            }

            Section("実機の設定の場所") {
                Text("このアプリで扱う設定はすべて「設定 > アクセシビリティ」以下にあります。視覚系は「画面表示とテキストサイズ」、動きは「動作」、読み上げは「読み上げコンテンツ」、字幕は「標準字幕とバリアフリー字幕」にまとまっています。")
                    .font(.callout)
            }
        }
        .navigationTitle("はじめに")
    }
}
