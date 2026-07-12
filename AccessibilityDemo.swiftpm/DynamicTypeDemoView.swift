import SwiftUI

// デモ3:Dynamic Type(ユーザーが設定した文字サイズ)への対応
struct DynamicTypeDemoView: View {
    @State private var mode: ExampleMode = .bad
    // デモしやすいように、画面内のプレビューだけ文字サイズを変えられるようにする
    @State private var previewSize: DynamicTypeSize = .accessibility3

    var body: some View {
        List {
            Section {
                ModePicker(mode: $mode)
            }

            Section("プレビューする文字サイズ") {
                Picker("文字サイズ", selection: $previewSize) {
                    ForEach(DynamicTypeSize.allCases, id: \.self) { size in
                        Text(sizeName(size)).tag(size)
                    }
                }
            }

            Section("お知らせカード") {
                NotificationCard(mode: mode)
                    // このカードだけ選択した文字サイズを適用する
                    .dynamicTypeSize(previewSize)
            }

            Section("解説") {
                if mode == .bad {
                    ExplanationText("font(.system(size: 13)) のような固定サイズと、固定の高さ・1行制限を使っているため、文字サイズを大きくしても文字が大きくならず、なったとしても途中で切れてしまいます。")
                } else {
                    ExplanationText(".headline や .body などのテキストスタイルを使い、高さや行数を固定しないことで、どの文字サイズでも内容がすべて読めます。実機では「設定 > アクセシビリティ > 画面表示とテキストサイズ > さらに大きな文字」で変更して確認できます。")
                }
            }
        }
        .navigationTitle("文字サイズ")
    }

    private func sizeName(_ size: DynamicTypeSize) -> String {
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
}

private struct NotificationCard: View {
    let mode: ExampleMode

    private let title = "重要なお知らせ"
    private let message = "7月20日 10:00〜12:00 はメンテナンスのため、すべてのサービスを一時停止します。"

    var body: some View {
        if mode == .bad {
            // 悪い例:固定フォントサイズ・固定の高さ・1行制限
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 13, weight: .bold))
                Text(message)
                    .font(.system(size: 11))
                    .lineLimit(1)
            }
            .frame(height: 50)
        } else {
            // 良い例:テキストスタイルを使い、高さも行数も固定しない
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(message)
                    .font(.body)
            }
            .padding(.vertical, 4)
        }
    }
}
