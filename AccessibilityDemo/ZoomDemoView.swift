import SwiftUI

// 視覚サポート:ズーム使用中のフォーカス位置の通知
// UIAccessibility.zoomFocusChanged(zoomType:toFrame:in:)
struct ZoomDemoView: View {
    @State private var showBanner = false
    @State private var bannerFrame: CGRect = .zero

    var body: some View {
        List {
            Section("バナーの表示位置") {
                bannerArea
            }

            Section("デモ") {
                Button("バナーを表示してズームに通知する") {
                    withAnimation {
                        showBanner = true
                    }
                    // バナー表示後にズームへフォーカス位置を通知する
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                        notifyZoomFocusChanged()
                    }
                    // デモ用に数秒後へ自動で隠す
                    DispatchQueue.main.asyncAfter(deadline: .now() + 4.0) {
                        withAnimation {
                            showBanner = false
                        }
                    }
                }
            }

            Section("試し方") {
                ExplanationText("実機で「設定 > アクセシビリティ > ズーム」をオンにし、3本指ダブルタップで画面を拡大した状態でボタンを押してください。拡大表示がバナーの位置へ移動します。")
            }

            Section("解説") {
                ExplanationText("ズームで画面の一部を拡大しているユーザーには、視界の外に表示された通知バナーなどが見えません。重要なUIを表示したときに UIAccessibility.zoomFocusChanged を呼ぶと、ズームのフォーカスをそのUIの位置へ移動するよう依頼できます。")
            }
        }
        .navigationTitle("ズームへの通知")
    }

    private var bannerArea: some View {
        ZStack {
            if showBanner {
                Text("新着メッセージが届きました")
                    .font(.callout.bold())
                    .foregroundStyle(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue, in: RoundedRectangle(cornerRadius: 10))
            } else {
                Text("(ここにバナーが表示されます)")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, minHeight: 60)
        .background(
            // バナー領域の画面上の位置を記録しておく
            GeometryReader { proxy in
                Color.clear
                    .onAppear {
                        bannerFrame = proxy.frame(in: .global)
                    }
                    .onChange(of: showBanner) { _ in
                        bannerFrame = proxy.frame(in: .global)
                    }
            }
        )
    }

    private func notifyZoomFocusChanged() {
        // SwiftUIからはUIViewを直接持たないため、キーウィンドウを基準に通知する
        guard let windowScene = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .first(where: { $0.activationState == .foregroundActive }),
            let window = windowScene.windows.first
        else { return }

        UIAccessibility.zoomFocusChanged(
            zoomType: .insertionPoint,
            toFrame: bannerFrame,
            in: window
        )
    }
}
