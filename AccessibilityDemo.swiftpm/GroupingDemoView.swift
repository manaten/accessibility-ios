import SwiftUI

// デモ2:リストの1行を1つの要素にまとめて読み上げる
struct GroupingDemoView: View {
    @State private var mode: ExampleMode = .bad

    private let articles = [
        Article(title: "VoiceOverの基本操作を覚えよう", author: "山田太郎", date: "7月10日", likeCount: 12),
        Article(title: "Dynamic Type対応のはじめ方", author: "佐藤花子", date: "7月8日", likeCount: 34),
        Article(title: "コントラスト比ってなに?", author: "鈴木一郎", date: "7月5日", likeCount: 8),
    ]

    var body: some View {
        List {
            Section {
                ModePicker(mode: $mode)
            }

            Section("記事一覧") {
                ForEach(articles) { article in
                    ArticleRow(article: article, mode: mode)
                }
            }

            Section("解説") {
                if mode == .bad {
                    ExplanationText("1行の中のタイトル・著者・日付・いいねボタンがすべて別の要素になっていて、1記事を把握するのに何度もスワイプが必要です。いいねボタンは「12」のような数字だけが読み上げられます。")
                } else {
                    ExplanationText("accessibilityElement(children: .combine)で1行を1要素にまとめ、1回の読み上げで記事の全体像が伝わるようにしています。いいねは「カスタムアクション」として提供し、ローター(上下スワイプ)から実行できます。")
                }
            }
        }
        .navigationTitle("グループ化")
    }
}

struct Article: Identifiable {
    let id = UUID()
    let title: String
    let author: String
    let date: String
    let likeCount: Int
}

private struct ArticleRow: View {
    let article: Article
    let mode: ExampleMode
    @State private var liked = false

    var body: some View {
        if mode == .good {
            rowContent
                // 行内の複数の要素を1つにまとめる
                .accessibilityElement(children: .combine)
                // ボタン操作はカスタムアクションとして提供する
                .accessibilityAction(named: "いいね") {
                    liked.toggle()
                }
        } else {
            rowContent
        }
    }

    private var rowContent: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(article.title)
                .font(.headline)
            HStack {
                Text(article.author)
                Text(article.date)
                Spacer()
                Button {
                    liked.toggle()
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: liked ? "heart.fill" : "heart")
                        Text("\(article.likeCount + (liked ? 1 : 0))")
                    }
                }
                .buttonStyle(.borderless)
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}
