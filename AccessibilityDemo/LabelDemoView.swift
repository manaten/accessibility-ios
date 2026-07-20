import SwiftUI

// デモ1:アイコンだけのボタンに適切なラベルを付ける
struct LabelDemoView: View {
    @State private var mode: ExampleMode = .bad
    @State private var isFavorite = false

    var body: some View {
        List {
            Section {
                ModePicker(mode: $mode)
            }

            Section("アイコンだけのボタン") {
                HStack(spacing: 40) {
                    favoriteButton
                    shareButton
                    deleteButton
                }
                .font(.title2)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
            }

            Section("小さすぎるタップ領域") {
                HStack {
                    Text("通知バナー")
                    Spacer()
                    closeButton
                }
            }

            Section("解説") {
                if mode == .bad {
                    ExplanationText("ラベルを付けていないため、VoiceOverはアイコン名から推測した内容(または無意味な内容)を読み上げます。お気に入りの登録状態も伝わりません。また、閉じるボタンはタップ領域が小さすぎて押しにくくなっています。")
                } else {
                    ExplanationText("accessibilityLabelで「何のボタンか」、accessibilityValueで「現在の状態」を伝えています。閉じるボタンは見た目を変えずにタップ領域を44×44pt以上に広げています。")
                }
            }
        }
        .navigationTitle("ラベル")
    }

    // お気に入りボタン(状態を持つ)
    private var favoriteButton: some View {
        Button {
            isFavorite.toggle()
        } label: {
            Image(systemName: isFavorite ? "heart.fill" : "heart")
                .foregroundStyle(.pink)
        }
        .modifier(FavoriteAccessibility(mode: mode, isFavorite: isFavorite))
    }

    private var shareButton: some View {
        Button {
            // デモのため処理なし
        } label: {
            Image(systemName: "square.and.arrow.up")
        }
        .modifier(SimpleLabelAccessibility(mode: mode, label: "共有"))
    }

    private var deleteButton: some View {
        Button {
            // デモのため処理なし
        } label: {
            Image(systemName: "trash")
                .foregroundStyle(.red)
        }
        .modifier(SimpleLabelAccessibility(mode: mode, label: "削除"))
    }

    // 閉じるボタン:悪い例はアイコンそのまま(約16pt)、
    // 良い例は見た目を変えずにタップ領域だけ44ptに拡大
    private var closeButton: some View {
        Button {
            // デモのため処理なし
        } label: {
            Image(systemName: "xmark")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .frame(
                    width: mode == .good ? 44 : nil,
                    height: mode == .good ? 44 : nil
                )
                .contentShape(Rectangle())
        }
        .modifier(SimpleLabelAccessibility(mode: mode, label: "閉じる"))
    }
}

// 良い例のときだけ、ラベルと状態(値)を付与する
private struct FavoriteAccessibility: ViewModifier {
    let mode: ExampleMode
    let isFavorite: Bool

    func body(content: Content) -> some View {
        if mode == .good {
            content
                .accessibilityLabel("お気に入り")
                .accessibilityValue(isFavorite ? "登録済み" : "未登録")
                .accessibilityHint("お気に入りへの登録を切り替えます")
        } else {
            content
        }
    }
}

// 良い例のときだけ、指定したラベルを付与する
private struct SimpleLabelAccessibility: ViewModifier {
    let mode: ExampleMode
    let label: String

    func body(content: Content) -> some View {
        if mode == .good {
            content.accessibilityLabel(label)
        } else {
            content
        }
    }
}
