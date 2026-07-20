import SwiftUI

// アプリのエントリーポイント(起動時に最初に実行される場所)
@main
struct AccessibilityDemoApp: App {
    // アクセスガイドの機能制限に応答するため、UIKitのAppDelegateを接続する
    @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
