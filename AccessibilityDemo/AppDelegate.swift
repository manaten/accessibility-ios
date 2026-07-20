import UIKit

// アクセスガイド(Guided Access)に「制限できる機能」を登録するためのAppDelegate。
// SwiftUIアプリからは @UIApplicationDelegateAdaptor 経由で利用する。
final class AppDelegate: NSObject, UIApplicationDelegate {
    // 制限機能を識別するユニークなID
    static let accountSettingsRestrictionID = "com.example.accessibility-demo.account-settings"
}

extension AppDelegate: UIGuidedAccessRestrictionDelegate {
    // 制限したい機能のIDをアクセスガイドに伝える
    var guidedAccessRestrictionIdentifiers: [String]? {
        [Self.accountSettingsRestrictionID]
    }

    // アクセスガイドのオプション画面に表示されるタイトル
    func textForGuidedAccessRestriction(withIdentifier restrictionIdentifier: String) -> String? {
        "アカウント設定"
    }

    // 詳細な説明
    func detailTextForGuidedAccessRestriction(withIdentifier restrictionIdentifier: String) -> String? {
        "アカウント設定の変更を制限します"
    }

    // アクセスガイド側で制限のオン/オフが変更されたときに呼ばれる
    func guidedAccessRestriction(
        withIdentifier restrictionIdentifier: String,
        didChange newRestrictionState: UIAccessibility.GuidedAccessRestrictionState
    ) {
        // 画面側で状態を再読み込みできるよう、アプリ内通知に変換して流す
        NotificationCenter.default.post(name: .guidedAccessRestrictionDidChange, object: nil)
    }
}

extension Notification.Name {
    static let guidedAccessRestrictionDidChange =
        Notification.Name("com.example.accessibility-demo.guidedAccessRestrictionDidChange")
}
