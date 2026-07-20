import SwiftUI

// テスト:Accessibility Inspector の Audit / performAccessibilityAudit で
// 問題を検出させるための「わざと問題を仕込んだ」画面
struct AuditSampleView: View {
    var body: some View {
        List {
            Section("わざと問題を仕込んだUI") {
                VStack(alignment: .leading, spacing: 24) {
                    // 問題1: コントラストが低いテキスト
                    Text("コントラストが低いテキスト")
                        .foregroundColor(Color(red: 0.8, green: 0.8, blue: 0.8))

                    // 問題2: タップ領域が小さく、ラベルもないボタン
                    Button(action: {}) {
                        Image(systemName: "square.and.arrow.up.fill")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    }
                    .frame(height: 20)

                    // 問題3: VoiceOverでフォーカスしても説明のないテキスト
                    Text("フォーカスできないテキスト")
                        .accessibilityElement(children: .ignore)

                    // 問題4: Dynamic Type非対応の固定サイズテキスト
                    Text("テキストサイズが size 指定")
                        .font(.system(size: 8))
                }
                .padding(.vertical, 8)
            }

            Section("検出される問題の例") {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Contrast Failed:コントラスト比が不足")
                    Text("Hit area is too small:タップ領域が小さすぎる")
                    Text("Element has no description:ラベルがない")
                    Text("Dynamic Type font sizes are unsupported:固定サイズ指定")
                }
                .font(.callout)
            }

            Section("試し方") {
                ExplanationText("シミュレータでこの画面を表示した状態で、Xcodeの「Xcode > Open Developer Tool > Accessibility Inspector」を開き、監査(Audit)タブの「Run Audit」を実行してください。上記の問題が自動検出されます。同じ監査は、UIテストの performAccessibilityAudit からも自動実行できます(リポジトリの UITests フォルダを参照)。")
            }

            Section("解説") {
                ExplanationText("Auditは手軽で強力ですが万能ではありません。たとえば「ラベルは付いているが内容が間違っている」ことは検出できません。自動チェックで機械的に見つかる問題を潰しつつ、VoiceOverを実際に(できれば目を閉じて)操作して、読み上げの冗長さ・順序・フォーカス位置を手動で確認することが大切です。")
            }
        }
        .navigationTitle("監査サンプル")
    }
}
