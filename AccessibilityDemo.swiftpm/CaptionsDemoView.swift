import SwiftUI

// 聴覚サポート:「クローズドキャプション+SDH」への対応
// UIKit: isClosedCaptioningEnabled + closedCaptioningStatusDidChangeNotification
struct CaptionsDemoView: View {
    @State private var captionsEnabled = UIAccessibility.isClosedCaptioningEnabled
    @State private var simulate = false

    private var showsCaptions: Bool { captionsEnabled || simulate }

    var body: some View {
        List {
            Section("現在の設定") {
                StatusRow(name: "クローズドキャプション+SDH", isOn: captionsEnabled)
                Toggle("オンの状態を再現する", isOn: $simulate)
            }

            Section("擬似ビデオプレイヤー") {
                ZStack {
                    Rectangle()
                        .fill(Color.black)
                    Image(systemName: "play.circle")
                        .font(.system(size: 44))
                        .foregroundStyle(.white)
                        .accessibilityLabel("再生")
                    VStack {
                        Spacer()
                        if showsCaptions {
                            Text("[音楽] アクセシビリティは特別対応ではなく品質です")
                                .font(.footnote)
                                .foregroundStyle(.white)
                                .padding(6)
                                .background(Color.black.opacity(0.7))
                                .padding(.bottom, 8)
                        }
                    }
                }
                .frame(height: 180)
                .listRowInsets(EdgeInsets())
                .accessibilityElement(children: .contain)
            }

            Section("解説") {
                ExplanationText("「設定 > アクセシビリティ > 標準字幕とバリアフリー字幕」の「クローズドキャプション+SDH」がオンのユーザーには、デフォルトで字幕を表示します。AVPlayerViewControllerなどOS標準のプレイヤーは自動対応しますが、独自実装のプレイヤーでは isClosedCaptioningEnabled を closedCaptioningStatusDidChangeNotification で監視して字幕表示を切り替える必要があります。必要がなければプレイヤーの独自実装は避けるのが安全です。")
            }
        }
        .navigationTitle("字幕")
        .onReceive(NotificationCenter.default.publisher(
            for: UIAccessibility.closedCaptioningStatusDidChangeNotification)) { _ in
            captionsEnabled = UIAccessibility.isClosedCaptioningEnabled
        }
    }
}
