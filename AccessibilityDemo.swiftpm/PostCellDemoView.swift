import SwiftUI
import Accessibility

// VoiceOver応用:SNSのポストセルの読み上げを最適化する
// UIKit: accessibilityLabelのoverride / accessibilityCustomActions / AXCustomContentProvider
// SwiftUI: .accessibilityLabel / .accessibilityAction(named:) / .accessibilityCustomContent
struct PostCellDemoView: View {
    @State private var mode: ReadingMode = .plain

    private let posts = [
        DemoPost(
            userName: "山田太郎", date: "7月19日",
            body: "アクセシビリティ本の執筆、いよいよ大詰めです!",
            replyCount: 3, repostCount: 12, likeCount: 45, viewCount: 1200
        ),
        DemoPost(
            userName: "佐藤花子", date: "7月18日",
            body: "VoiceOverのローター、使いこなすと手放せない",
            replyCount: 0, repostCount: 2, likeCount: 18, viewCount: 560
        ),
    ]

    var body: some View {
        List {
            Section {
                Picker("読み上げ方式", selection: $mode) {
                    ForEach(ReadingMode.allCases) { mode in
                        Text(mode.rawValue).tag(mode)
                    }
                }
                .pickerStyle(.segmented)
            }

            Section("タイムライン") {
                ForEach(posts) { post in
                    PostRow(post: post, mode: mode)
                }
            }

            Section("解説") {
                switch mode {
                case .plain:
                    ExplanationText("名前・日付・本文・各ボタンがすべて別の要素です。1つのポストを把握するのに何度もスワイプが必要で、ボタンは数字だけが読み上げられます。")
                case .combined:
                    ExplanationText("ポスト全体を1要素にし、accessibilityLabelにすべての情報を連結しています(0件の項目は省略)。返信やいいねはカスタムアクションとして提供し、フォーカス中に上下スワイプで実行できます。晴眼者の「ポスト単位で流し読みする」体験に近づきますが、毎回すべて読み上げられるため、件数まで聞くのは負荷が高めです。")
                case .customContent:
                    ExplanationText("毎回必ず知りたい「名前・日付・本文」だけをaccessibilityLabelにし、返信数などの補足情報はAccessibility Custom Content APIに載せています。ローターを「詳細情報」に合わせて上下スワイプすると残りの情報を確認できます。UIKitでは AXCustomContentProvider プロトコル、SwiftUIでは .accessibilityCustomContent で実装します。")
                }
            }
        }
        .navigationTitle("ポストの読み上げ")
    }
}

struct DemoPost: Identifiable {
    let id = UUID()
    let userName: String
    let date: String
    let body: String
    let replyCount: Int
    let repostCount: Int
    let likeCount: Int
    let viewCount: Int
}

// 読み上げ方式(本で紹介されている段階を切り替えて比較できるようにする)
private enum ReadingMode: String, CaseIterable, Identifiable {
    case plain = "未対応"
    case combined = "すべて連結"
    case customContent = "Custom Content"

    var id: String { rawValue }
}

private struct PostRow: View {
    let post: DemoPost
    let mode: ReadingMode
    @State private var liked = false

    var body: some View {
        switch mode {
        case .plain:
            content
        case .combined:
            content
                // セル全体を1つの要素にして、全情報を連結して読み上げる
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(combinedLabel)
                .accessibilityAction(named: "返信") {}
                .accessibilityAction(named: "リポスト") {}
                .accessibilityAction(named: "いいね") { liked.toggle() }
                .accessibilityAction(named: "シェア") {}
        case .customContent:
            content
                // デフォルトの読み上げは「名前・日付・本文」だけに絞る
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("\(post.userName), \(post.date), \(post.body)")
                // 補足情報はローターの「詳細情報」から確認できるようにする
                .accessibilityCustomContent("返信数", "\(post.replyCount)回の返信")
                .accessibilityCustomContent("リポスト数", "\(post.repostCount)回のリポスト")
                .accessibilityCustomContent("いいね数", "\(post.likeCount)回のいいね")
                .accessibilityCustomContent("表示数", "\(post.viewCount)回の表示")
                .accessibilityAction(named: "返信") {}
                .accessibilityAction(named: "リポスト") {}
                .accessibilityAction(named: "いいね") { liked.toggle() }
                .accessibilityAction(named: "シェア") {}
        }
    }

    // すべて連結する場合のラベル。0件の項目は読み上げに含めない
    private var combinedLabel: String {
        var labels = [post.userName, post.date, post.body]
        if post.replyCount != 0 {
            labels.append("\(post.replyCount)回の返信")
        }
        if post.repostCount != 0 {
            labels.append("\(post.repostCount)回のリポスト")
        }
        if post.likeCount != 0 {
            labels.append("\(post.likeCount)回のいいね")
        }
        if post.viewCount != 0 {
            labels.append("\(post.viewCount)回の表示")
        }
        return labels.joined(separator: ", ")
    }

    private var content: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "person.crop.circle.fill")
                .font(.system(size: 40))
                .foregroundStyle(.gray)
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(post.userName)
                        .font(.subheadline.bold())
                    Text(post.date)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Text(post.body)
                HStack(spacing: 24) {
                    actionButton(icon: "bubble.left", count: post.replyCount)
                    actionButton(icon: "arrow.2.squarepath", count: post.repostCount)
                    Button {
                        liked.toggle()
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: liked ? "heart.fill" : "heart")
                            Text("\(post.likeCount + (liked ? 1 : 0))")
                        }
                    }
                    .buttonStyle(.borderless)
                    actionButton(icon: "chart.bar", count: post.viewCount)
                    Button {
                        // デモのため処理なし
                    } label: {
                        Image(systemName: "square.and.arrow.up")
                    }
                    .buttonStyle(.borderless)
                }
                .font(.footnote)
                .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }

    private func actionButton(icon: String, count: Int) -> some View {
        Button {
            // デモのため処理なし
        } label: {
            HStack(spacing: 4) {
                Image(systemName: icon)
                if count > 0 {
                    Text("\(count)")
                }
            }
        }
        .buttonStyle(.borderless)
    }
}
