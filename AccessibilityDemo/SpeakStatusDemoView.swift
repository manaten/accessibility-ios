import SwiftUI

// 視覚サポート:「選択項目の読み上げ」「画面の読み上げ」の検知
// UIKit: isSpeakSelectionEnabled / isSpeakScreenEnabled +
//        speakSelectionStatusDidChangeNotification / speakScreenStatusDidChangeNotification
struct SpeakStatusDemoView: View {
    @State private var speakSelection = UIAccessibility.isSpeakSelectionEnabled
    @State private var speakScreen = UIAccessibility.isSpeakScreenEnabled
    @State private var isPlaying = true
    @State private var pauseMessage: String?

    var body: some View {
        List {
            Section("現在の設定") {
                StatusRow(name: "選択項目の読み上げ", isOn: speakSelection)
                StatusRow(name: "画面の読み上げ", isOn: speakScreen)
            }

            Section("擬似ミュージックプレイヤー") {
                HStack {
                    Image(systemName: "music.note")
                        .accessibilityHidden(true)
                    Text("サンプルサウンド")
                    Spacer()
                    Button {
                        isPlaying.toggle()
                        pauseMessage = nil
                    } label: {
                        Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                    }
                    .accessibilityLabel(isPlaying ? "一時停止" : "再生")
                }
                Text(isPlaying ? "再生中…" : "停止中")
                    .foregroundStyle(.secondary)
                if let pauseMessage {
                    Text(pauseMessage)
                        .font(.footnote)
                        .foregroundStyle(.orange)
                }
            }

            Section("解説") {
                ExplanationText("「設定 > アクセシビリティ > 読み上げコンテンツ」の「選択項目の読み上げ」「画面の読み上げ」の設定変更を検知するデモです。設定をオンにすると、再生中の音を一時停止します(読み上げ音声とアプリの音が重ならないようにするための対応例)。独自に音声や動画を再生するアプリでは、このような配慮が必要になることがあります。なお電子書籍のような独自のページめくりを持つアプリでは、accessibilityScroll をオーバーライドして「画面の読み上げ」の自動ページ送りに対応します。")
            }
        }
        .navigationTitle("読み上げ機能の検知")
        .onReceive(NotificationCenter.default.publisher(
            for: UIAccessibility.speakSelectionStatusDidChangeNotification)) { _ in
            handleChange()
        }
        .onReceive(NotificationCenter.default.publisher(
            for: UIAccessibility.speakScreenStatusDidChangeNotification)) { _ in
            handleChange()
        }
    }

    private func handleChange() {
        speakSelection = UIAccessibility.isSpeakSelectionEnabled
        speakScreen = UIAccessibility.isSpeakScreenEnabled

        if (speakSelection || speakScreen) && isPlaying {
            // 読み上げ音声と重ならないよう再生を止める
            isPlaying = false
            pauseMessage = "読み上げ機能を検知したため、再生を一時停止しました"
        }
    }
}
