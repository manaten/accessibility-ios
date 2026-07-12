import SwiftUI

// 「悪い例 / 良い例」の切り替え状態
enum ExampleMode: String, CaseIterable, Identifiable {
    case bad = "悪い例"
    case good = "良い例"

    var id: String { rawValue }
}

// 各デモ画面の上部に置く、悪い例/良い例のセグメントコントロール
struct ModePicker: View {
    @Binding var mode: ExampleMode

    var body: some View {
        Picker("例の切り替え", selection: $mode) {
            ForEach(ExampleMode.allCases) { mode in
                Text(mode.rawValue).tag(mode)
            }
        }
        .pickerStyle(.segmented)
    }
}

// 「解説」セクションの本文テキスト
struct ExplanationText: View {
    let text: String

    init(_ text: String) {
        self.text = text
    }

    var body: some View {
        Text(text)
            .font(.callout)
            .foregroundStyle(.secondary)
    }
}

// アクセシビリティ設定の現在値(オン/オフ)を表示する行
struct StatusRow: View {
    let name: String
    let isOn: Bool

    var body: some View {
        HStack {
            Text(name)
            Spacer()
            Text(isOn ? "オン" : "オフ")
                .font(.subheadline.bold())
                .foregroundStyle(isOn ? Color.green : Color.secondary)
        }
        // 名前と値をまとめて読み上げる
        .accessibilityElement(children: .combine)
    }
}

// Dynamic Typeサイズの表示名
func typeSizeName(_ size: DynamicTypeSize) -> String {
    switch size {
    case .xSmall: return "xSmall"
    case .small: return "small"
    case .medium: return "medium"
    case .large: return "large(標準)"
    case .xLarge: return "xLarge"
    case .xxLarge: return "xxLarge"
    case .xxxLarge: return "xxxLarge"
    case .accessibility1: return "アクセシビリティ1"
    case .accessibility2: return "アクセシビリティ2"
    case .accessibility3: return "アクセシビリティ3"
    case .accessibility4: return "アクセシビリティ4"
    case .accessibility5: return "アクセシビリティ5"
    @unknown default: return "不明"
    }
}

// 画面内プレビュー用の文字サイズ選択
struct TypeSizePicker: View {
    @Binding var selection: DynamicTypeSize

    var body: some View {
        Picker("文字サイズ", selection: $selection) {
            ForEach(DynamicTypeSize.allCases, id: \.self) { size in
                Text(typeSizeName(size)).tag(size)
            }
        }
    }
}
