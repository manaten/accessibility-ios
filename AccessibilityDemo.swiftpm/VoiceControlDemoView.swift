import SwiftUI

// 身体サポート:「音声コントロール」への対応
// UIKit: accessibilityUserInputLabels で複数の呼び名を優先順に指定
// SwiftUI: .accessibilityInputLabels([...])
struct VoiceControlDemoView: View {
    @State private var messageText = "打ち合わせの時間を変更できますか?"
    @State private var sent = false

    var body: some View {
        List {
            Section("メッセージ作成(デモ)") {
                TextField("メッセージ", text: $messageText, axis: .vertical)
                    .lineLimit(2...4)

                Button {
                    sent = true
                } label: {
                    Label("送信", systemImage: "paperplane.fill")
                }
                // 音声コントロールで使える呼び名を優先順に複数指定する
                .accessibilityInputLabels(["送信", "メッセージを送信", "メール"])

                if sent {
                    Text("送信しました(デモ)")
                        .font(.footnote)
                        .foregroundStyle(.green)
                }
            }

            Section("試し方") {
                ExplanationText("実機で「設定 > アクセシビリティ > 音声コントロール」をオンにします(日本語はiOS 16以降)。「送信 をタップ」でも「メッセージを送信 をタップ」でもボタンを押せます。「番号を表示」と話すと、画面上の操作対象に番号が振られます。")
            }

            Section("解説") {
                ExplanationText("音声コントロールはVoiceOverと同じ accessibilityLabel を使って要素を特定するため、ラベルは長すぎず簡潔にすることが重要です。加えて accessibilityUserInputLabels(SwiftUIでは accessibilityInputLabels)を使うと、ユーザーが呼びそうな別名を複数登録でき、発話での操作がしやすくなります。")
            }
        }
        .navigationTitle("音声コントロール")
    }
}
