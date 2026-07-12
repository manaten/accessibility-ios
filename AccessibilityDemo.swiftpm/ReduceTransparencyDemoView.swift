import SwiftUI

// 視覚サポート:「透明度を下げる」への対応
// UIKit: UIAccessibility.isReduceTransparencyEnabled + reduceTransparencyStatusDidChangeNotification
// SwiftUI: @Environment(\.accessibilityReduceTransparency)
struct ReduceTransparencyDemoView: View {
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency
    @State private var simulate = false

    private var isReduced: Bool { reduceTransparency || simulate }

    var body: some View {
        List {
            Section("現在の設定") {
                StatusRow(name: "透明度を下げる", isOn: reduceTransparency)
                Toggle("オンの状態を再現する", isOn: $simulate)
            }

            Section("対応済みのカード") {
                sampleCard(reduced: isReduced)
            }

            Section("未対応のカード(常に半透明)") {
                sampleCard(reduced: false)
            }

            Section("解説") {
                ExplanationText("半透明(すりガラス)のUIは、背景と文字が重なって読みにくくなることがあります。「設定 > アクセシビリティ > 画面表示とテキストサイズ > 透明度を下げる」がオンのときは、不透明な背景に切り替えます。UIKitでは isReduceTransparencyEnabled を reduceTransparencyStatusDidChangeNotification で監視、SwiftUIでは @Environment(\\.accessibilityReduceTransparency) を参照します。")
            }
        }
        .navigationTitle("透明度を下げる")
    }

    private func sampleCard(reduced: Bool) -> some View {
        ZStack {
            // 写真の代わりのカラフルな背景
            LinearGradient(
                colors: [.orange, .pink, .purple],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            Text("背景のコンテンツ 背景のコンテンツ 背景のコンテンツ 背景のコンテンツ 背景のコンテンツ")
                .font(.footnote)
                .foregroundStyle(.white)
                .padding(8)

            // 前面の通知カード
            Group {
                if reduced {
                    // 不透明な背景に切り替える
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(uiColor: .systemBackground))
                } else {
                    // すりガラス表現
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.ultraThinMaterial)
                }
            }
            .frame(width: 240, height: 70)
            .overlay {
                Text("お知らせ:今夜メンテナンスがあります")
                    .font(.callout)
                    .padding(8)
            }
        }
        .frame(height: 140)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .listRowInsets(EdgeInsets())
    }
}
