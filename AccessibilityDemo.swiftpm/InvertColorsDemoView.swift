import SwiftUI

// 視覚サポート:「色の反転(スマート)」への対応
// UIKit: accessibilityIgnoresInvertColors = true で反転対象から除外
// SwiftUI: .accessibilityIgnoresInvertColors(true)
struct InvertColorsDemoView: View {
    @Environment(\.accessibilityInvertColors) private var invertColors

    var body: some View {
        List {
            Section("現在の設定") {
                StatusRow(name: "色を反転", isOn: invertColors)
            }

            Section("写真(反転除外を指定済み)") {
                samplePhoto
                    // スマート反転のときも写真の色を保つ
                    .accessibilityIgnoresInvertColors(true)
            }

            Section("写真(未対応・反転されてしまう)") {
                samplePhoto
            }

            Section("解説") {
                ExplanationText("「スマート反転」は画面の色を反転しますが、写真や動画まで反転すると内容が分からなくなります。写真などのビューに accessibilityIgnoresInvertColors を指定すると反転対象から除外されます。実機の「設定 > アクセシビリティ > 画面表示とテキストサイズ > 色を反転(スマート)」をオンにして、2つの写真の見え方を比較してください。UIでは何もしなければそのまま反転されるため、対応が必要なのは基本的に写真・動画だけです。")
            }
        }
        .navigationTitle("色の反転")
    }

    // 写真の代わりのサンプル画像
    private var samplePhoto: some View {
        ZStack {
            LinearGradient(
                colors: [.cyan, .blue, .indigo],
                startPoint: .top,
                endPoint: .bottom
            )
            Image(systemName: "sun.max.fill")
                .font(.system(size: 36))
                .foregroundStyle(.yellow)
                .offset(x: 70, y: -20)
            Image(systemName: "photo")
                .font(.system(size: 30))
                .foregroundStyle(.white.opacity(0.8))
        }
        .frame(height: 120)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .accessibilityLabel("青空と太陽のサンプル写真")
    }
}
