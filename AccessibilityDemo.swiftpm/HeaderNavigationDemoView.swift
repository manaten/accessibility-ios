import SwiftUI

// VoiceOver応用:見出しトレイトで横スクロールのカルーセルを飛ばし読みできるようにする
// UIKit: accessibilityTraits = .header
// SwiftUI: .accessibilityAddTraits(.isHeader)
struct HeaderNavigationDemoView: View {
    @State private var mode: ExampleMode = .bad

    private let sections: [CarouselSection] = [
        CarouselSection(title: "おすすめのアプリ", color: .blue),
        CarouselSection(title: "新着アプリ", color: .green),
        CarouselSection(title: "ランキング", color: .orange),
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                ModePicker(mode: $mode)
                    .padding(.horizontal)

                ForEach(sections) { section in
                    carouselSection(title: section.title, color: section.color)
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text("解説")
                        .font(.headline)
                    if mode == .bad {
                        ExplanationText("見出しに見えるテキストも、VoiceOverにとってはただのテキストです。次のセクションへ行くには、カルーセルの中のカードをすべてスワイプで通過する必要があり、目的のセクションにたどり着くのが大変です。")
                    } else {
                        ExplanationText("見出しに .isHeader トレイト(UIKitでは accessibilityTraits = .header)を付けています。ローターを「見出し」に合わせて上下スワイプすると、カルーセルを飛ばしてセクション単位でジャンプできます。App Storeのような横スクロールが並ぶ画面では必須の対応です。")
                    }
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .navigationTitle("見出しジャンプ")
    }

    private func carouselSection(title: String, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.title3.bold())
                .padding(.horizontal)
                .modifier(HeaderTraitModifier(enabled: mode == .good))

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(1...6, id: \.self) { index in
                        appCard(name: "アプリ\(index)", color: color)
                    }
                }
                .padding(.horizontal)
            }
        }
    }

    private func appCard(name: String, color: Color) -> some View {
        VStack(spacing: 8) {
            RoundedRectangle(cornerRadius: 16)
                .fill(color.opacity(0.25))
                .frame(width: 72, height: 72)
                .overlay {
                    Image(systemName: "app.fill")
                        .font(.title)
                        .foregroundStyle(color)
                }
            Text(name)
                .font(.caption)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel(name)
    }
}

// カルーセル1セクション分の情報
private struct CarouselSection: Identifiable {
    let title: String
    let color: Color

    var id: String { title }
}

// 良い例のときだけ見出しトレイトを付与する
private struct HeaderTraitModifier: ViewModifier {
    let enabled: Bool

    func body(content: Content) -> some View {
        if enabled {
            content.accessibilityAddTraits(.isHeader)
        } else {
            content
        }
    }
}
