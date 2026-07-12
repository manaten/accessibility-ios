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
