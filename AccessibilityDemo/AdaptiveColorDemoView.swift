import SwiftUI

// 視覚サポート:「ダークモード」「コントラストを上げる」への対応
// 独自色は ライト/ダーク × 標準/高コントラスト の4通りを定義する
struct AdaptiveColorDemoView: View {
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.colorSchemeContrast) private var colorSchemeContrast

    // 本のサンプルと同じ、トレイトに応じて4通りに解決される独自色
    private static let brandGreen = UIColor { traitCollection in
        switch (traitCollection.accessibilityContrast, traitCollection.userInterfaceStyle) {
        case (.high, .dark):
            return UIColor(red: 0.60, green: 1.00, blue: 0.65, alpha: 1)
        case (_, .dark):
            return UIColor(red: 0.25, green: 0.75, blue: 0.40, alpha: 1)
        case (.high, _):
            return UIColor(red: 0.00, green: 0.30, blue: 0.13, alpha: 1)
        default:
            return UIColor(red: 0.13, green: 0.55, blue: 0.28, alpha: 1)
        }
    }

    var body: some View {
        List {
            Section("現在の設定") {
                StatusRow(name: "ダークモード", isOn: colorScheme == .dark)
                StatusRow(name: "コントラストを上げる", isOn: colorSchemeContrast == .increased)
            }

            Section("現在の設定で解決された色") {
                swatchRow(color: Color(uiColor: Self.brandGreen), label: "独自定義のブランドグリーン")
                swatchRow(color: Color(uiColor: .systemGreen), label: "システムグリーン(自動対応)")
            }

            Section("独自色の4通りの定義") {
                swatchRow(color: resolved(dark: false, high: false), label: "ライト")
                swatchRow(color: resolved(dark: false, high: true), label: "ライト + 高コントラスト")
                swatchRow(color: resolved(dark: true, high: false), label: "ダーク")
                swatchRow(color: resolved(dark: true, high: true), label: "ダーク + 高コントラスト")
            }

            Section("解説") {
                ExplanationText("システム提供色(systemGreen など)を使えば「ダークモード」「コントラストを上げる」に自動対応できます。独自色を使う場合は、UIColor のクロージャ初期化(または Asset Catalog)で、モードとコントラストの組み合わせごとの色を定義します。「設定 > アクセシビリティ > 画面表示とテキストサイズ > コントラストを上げる」とダークモードを切り替えて、上の色が変わることを確認してください。")
            }
        }
        .navigationTitle("ダークモードとコントラスト")
    }

    // 指定のトレイトで解決した色(比較表示用)
    private func resolved(dark: Bool, high: Bool) -> Color {
        let traits = UITraitCollection(traitsFrom: [
            UITraitCollection(userInterfaceStyle: dark ? .dark : .light),
            UITraitCollection(accessibilityContrast: high ? .high : .normal),
        ])
        return Color(uiColor: Self.brandGreen.resolvedColor(with: traits))
    }

    private func swatchRow(color: Color, label: String) -> some View {
        HStack {
            RoundedRectangle(cornerRadius: 6)
                .fill(color)
                .frame(width: 44, height: 28)
                .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.secondary.opacity(0.3)))
            Text(label)
        }
        .accessibilityElement(children: .combine)
    }
}
