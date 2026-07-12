import SwiftUI

// 視覚サポート:「視差効果を減らす」への対応
// UIKit: UIAccessibility.isReduceMotionEnabled + reduceMotionStatusDidChangeNotification
// SwiftUI: @Environment(\.accessibilityReduceMotion)
struct ReduceMotionDemoView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var simulate = false
    @State private var showCard = false

    private var isReduced: Bool { reduceMotion || simulate }

    var body: some View {
        List {
            Section("現在の設定") {
                StatusRow(name: "視差効果を減らす", isOn: reduceMotion)
                Toggle("オンの状態を再現する", isOn: $simulate)
            }

            Section("デモ") {
                Button(showCard ? "通知カードを隠す" : "通知カードを表示") {
                    if isReduced {
                        // 動きの代わりにクロスフェードで表示する
                        withAnimation(.easeInOut(duration: 0.3)) {
                            showCard.toggle()
                        }
                    } else {
                        // 通常は下からスライドイン
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                            showCard.toggle()
                        }
                    }
                }

                ZStack {
                    if showCard {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.blue)
                            .frame(height: 70)
                            .overlay {
                                Text("新着メッセージがあります")
                                    .foregroundStyle(.white)
                            }
                            .transition(
                                isReduced
                                    ? .opacity
                                    : .move(edge: .bottom).combined(with: .opacity)
                            )
                    }
                }
                .frame(height: 90)
                .frame(maxWidth: .infinity)
                .clipped()
            }

            Section("解説") {
                ExplanationText("「設定 > アクセシビリティ > 動作 > 視差効果を減らす」がオンのユーザーには、大きな動きのあるアニメーションが不快感や体調不良の原因になることがあります。オンのときはアニメーションを省略するか、クロスフェードなど穏やかな表現に置き換えます。UIKitでは isReduceMotionEnabled と reduceMotionStatusDidChangeNotification(iOS 14以降は prefersCrossFadeTransitions も)、SwiftUIでは @Environment(\\.accessibilityReduceMotion) を使います。アニメーションがないと成立しないUXは、そもそも避けるのが安全です。")
            }
        }
        .navigationTitle("視差効果を減らす")
    }
}
