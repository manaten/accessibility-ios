import SwiftUI

// 視覚サポート:カスタムフォントのDynamic Type対応
// UIKit: UIFontMetrics(forTextStyle:).scaledFont(for:) + adjustsFontForContentSizeCategory
// SwiftUI: Font.custom(_:size:relativeTo:)
struct CustomFontDemoView: View {
    @State private var previewSize: DynamicTypeSize = .accessibility1

    private let sample = "Georgia 12pt のサンプル"

    var body: some View {
        List {
            Section("プレビューする文字サイズ") {
                TypeSizePicker(selection: $previewSize)
            }

            Section("サンプル") {
                VStack(alignment: .leading, spacing: 16) {
                    sampleBlock(caption: "テキストスタイル .headline(拡大される)") {
                        Text(sample).font(.headline)
                    }
                    sampleBlock(caption: "固定サイズ 17pt(拡大されない)") {
                        Text(sample).font(.system(size: 17))
                    }
                    sampleBlock(caption: "カスタムフォント + relativeTo(拡大される)") {
                        Text(sample).font(.custom("Georgia", size: 17, relativeTo: .headline))
                    }
                    sampleBlock(caption: "カスタムフォント固定サイズ(拡大されない)") {
                        Text(sample).font(.custom("Georgia", fixedSize: 17))
                    }
                    sampleBlock(caption: "UIKit: UIFontMetricsでスケール") {
                        MetricsScaledLabel(text: sample)
                    }
                }
                .padding(.vertical, 4)
                // この中だけ選択した文字サイズを適用する
                .dynamicTypeSize(previewSize)
            }

            Section("解説") {
                ExplanationText("カスタムフォントでも、SwiftUIなら Font.custom の relativeTo:、UIKitなら UIFontMetrics(forTextStyle:) を使うことでDynamic Typeに対応できます。ポイントは「12pt」のようなピクセル指定ではなく、.headline のような意味論(テキストスタイル)でデザインすることです。※UIKitのサンプル(最下段)は画面内プレビューに追従しない場合がありますが、OSの文字サイズ設定には追従します。")
            }
        }
        .navigationTitle("カスタムフォント")
    }

    private func sampleBlock<Content: View>(caption: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(caption)
                .font(.caption)
                .foregroundStyle(.secondary)
                // 説明キャプションは大きくしなくてよいので固定
                .dynamicTypeSize(.medium)
            content()
        }
    }
}

// 本のUIKitサンプルと同じ、UIFontMetricsでスケールするUILabel
private struct MetricsScaledLabel: UIViewRepresentable {
    let text: String

    func makeUIView(context: Context) -> UILabel {
        let label = UILabel()
        label.numberOfLines = 0
        let baseFont = UIFont(name: "Georgia", size: 17) ?? UIFont.systemFont(ofSize: 17)
        label.font = UIFontMetrics(forTextStyle: .headline).scaledFont(for: baseFont)
        label.adjustsFontForContentSizeCategory = true
        label.text = text
        label.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        return label
    }

    func updateUIView(_ uiView: UILabel, context: Context) {
        uiView.text = text
    }
}
