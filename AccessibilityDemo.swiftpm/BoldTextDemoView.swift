import SwiftUI

// 視覚サポート:「文字を太くする」への対応
// UIKit: UIAccessibility.isBoldTextEnabled + boldTextStatusDidChangeNotification
// SwiftUI: @Environment(\.legibilityWeight)
struct BoldTextDemoView: View {
    @Environment(\.legibilityWeight) private var legibilityWeight

    private var isBold: Bool { legibilityWeight == .bold }
    private let sample = "Hello, Accessibility! こんにちは"

    var body: some View {
        List {
            Section("現在の設定") {
                StatusRow(name: "文字を太くする", isOn: isBold)
            }

            Section("システムフォント(自動で太字になる)") {
                Text(sample)
            }

            Section("カスタムフォント(手動対応済み)") {
                // 設定に応じてBold版のフォントに差し替える
                Text(sample)
                    .font(.custom(isBold ? "AvenirNext-Bold" : "AvenirNext-Regular", size: 17))
            }

            Section("カスタムフォント(未対応・太くならない)") {
                Text(sample)
                    .font(.custom("AvenirNext-Regular", size: 17))
            }

            Section("解説") {
                ExplanationText("「設定 > アクセシビリティ > 画面表示とテキストサイズ > 文字を太くする」をオンにして比較してください。システムフォントは自動で太字になりますが、カスタムフォントは対応が必要です。UIKitでは isBoldTextEnabled の値を boldTextStatusDidChangeNotification で監視してフォントを差し替えます。SwiftUIでは @Environment(\\.legibilityWeight) で同じことができます。そもそも不要なカスタムフォントを使わないのが最も確実な対応です。")
            }
        }
        .navigationTitle("太字テキスト")
    }
}
