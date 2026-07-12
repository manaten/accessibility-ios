import SwiftUI

// 視覚サポート:「カラー以外での区別」「カラーフィルタ」への対応
// UIKit: UIAccessibility.shouldDifferentiateWithoutColor / isGrayscaleEnabled
// SwiftUI: @Environment(\.accessibilityDifferentiateWithoutColor)
struct DifferentiateWithoutColorDemoView: View {
    @Environment(\.accessibilityDifferentiateWithoutColor) private var differentiateWithoutColor
    @State private var grayscaleEnabled = UIAccessibility.isGrayscaleEnabled
    @State private var simulate = false

    // どちらかの設定がオンなら、色以外の情報を追加する
    private var needsExtraInfo: Bool { differentiateWithoutColor || grayscaleEnabled || simulate }

    var body: some View {
        List {
            Section("現在の設定") {
                StatusRow(name: "カラー以外で区別", isOn: differentiateWithoutColor)
                StatusRow(name: "カラーフィルタ(グレースケール)", isOn: grayscaleEnabled)
                Toggle("オンの状態を再現する", isOn: $simulate)
            }

            Section("予約の空き状況") {
                statusRow(day: "7月20日(月)", available: true)
                statusRow(day: "7月21日(火)", available: false)
                statusRow(day: "7月22日(水)", available: true)
            }

            Section("解説") {
                ExplanationText("空き状況を緑と赤の丸だけで表すと、色覚特性やグレースケール表示では区別できません。「カラー以外で区別」(設定 > アクセシビリティ > 画面表示とテキストサイズ)がオンのときは、形(○×)やテキストなど色以外の情報を追加します。もっとも、この設定に関係なく最初から色だけに頼らないデザインにするのが理想です。UIKitでは shouldDifferentiateWithoutColor と differentiateWithoutColorDidChangeNotification、グレースケールは isGrayscaleEnabled と grayscaleStatusDidChangeNotification で監視します。")
            }
        }
        .navigationTitle("カラー以外での区別")
        .onReceive(NotificationCenter.default.publisher(
            for: UIAccessibility.grayscaleStatusDidChangeNotification)) { _ in
            grayscaleEnabled = UIAccessibility.isGrayscaleEnabled
        }
    }

    private func statusRow(day: String, available: Bool) -> some View {
        HStack {
            Text(day)
            Spacer()
            if needsExtraInfo {
                // 色 + 形 + テキストで伝える
                HStack(spacing: 4) {
                    Image(systemName: available ? "circle" : "xmark")
                    Text(available ? "空きあり" : "満席")
                }
                .font(.subheadline)
                .foregroundStyle(available ? Color.green : Color.red)
            } else {
                // 色だけで伝えている(避けたい状態)
                Circle()
                    .fill(available ? Color.green : Color.red)
                    .frame(width: 12, height: 12)
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(day)、\(available ? "空きあり" : "満席")")
    }
}
