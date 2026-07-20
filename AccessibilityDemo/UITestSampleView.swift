import SwiftUI

// テスト:UI Testingから accessibilityIdentifier で要素を取得するためのサンプル。
// リポジトリの UITests/AccessibilityDemoUITests.swift がこの画面を検証する。
struct UITestSampleView: View {
    @State private var tapCount = 0

    var body: some View {
        List {
            Section("テスト対象の要素") {
                VStack(spacing: 24) {
                    Button {
                        tapCount += 1
                    } label: {
                        Image(systemName: "hand.tap.fill")
                            .font(.title2)
                    }
                    .frame(width: 44, height: 44)
                    // テストから要素を取得するためのID(画面には表示されない)
                    .accessibilityIdentifier("My Button")
                    .accessibilityLabel("my button label")
                    .accessibilityHint("my button hint")

                    Image(systemName: "photo")
                        .font(.system(size: 40))
                        .foregroundStyle(.blue)
                        .accessibilityIdentifier("My Image")
                        .accessibilityLabel("my image label")

                    Text("タップ回数: \(tapCount)")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
            }

            Section("解説") {
                ExplanationText("UIテストから要素を取得するときは、accessibilityLabel ではなく accessibilityIdentifier を使います。labelはユーザーに読み上げられる文言なので、文言変更やローカライズで変わり得ますが、identifierは画面に表示されないテスト専用のIDなので、アプリを更新しても不変でいられます。このリポジトリの UITests フォルダに、この画面のボタンが44pt以上であることと、ラベルが正しいことを検証するテストコードがあります。")
            }
        }
        .navigationTitle("UIテスト用サンプル")
    }
}
