import SwiftUI

// 認知サポート:「アクセスガイド」への対応
// UIKit: isGuidedAccessEnabled + guidedAccessStatusDidChangeNotification
//        UIGuidedAccessRestrictionDelegate(AppDelegate.swift を参照)
struct GuidedAccessDemoView: View {
    @State private var guidedAccessOn = UIAccessibility.isGuidedAccessEnabled
    @State private var restrictionDenied =
        UIAccessibility.guidedAccessRestrictionState(
            forIdentifier: AppDelegate.accountSettingsRestrictionID) == .deny
    @State private var simulateDenied = false
    @State private var mailNotification = true

    private var isRestricted: Bool { restrictionDenied || simulateDenied }

    var body: some View {
        List {
            Section("現在の設定") {
                StatusRow(name: "アクセスガイド", isOn: guidedAccessOn)
                StatusRow(name: "アカウント設定の制限", isOn: isRestricted)
                Toggle("制限された状態を再現する", isOn: $simulateDenied)
            }

            Section("アカウント設定(デモ)") {
                if isRestricted {
                    Label("アクセスガイドにより制限されています", systemImage: "lock.fill")
                        .foregroundStyle(.secondary)
                } else {
                    Toggle("メール通知", isOn: $mailNotification)
                    Button("パスワードを変更") {
                        // デモのため処理なし
                    }
                }
            }

            Section("試し方") {
                ExplanationText("実機で「設定 > アクセシビリティ > アクセスガイド」をオンにし、このアプリでサイドボタンをトリプルクリックしてアクセスガイドを開始します。「オプション」に、このアプリが登録した「アカウント設定」の制限スイッチが表示され、オフにすると上のセクションが制限されます。")
            }

            Section("解説") {
                ExplanationText("アクセスガイドは、1つのアプリだけ使えるようにデバイスを固定する機能で、認知面のサポートや教育・展示用途で使われます。isGuidedAccessEnabled と guidedAccessStatusDidChangeNotification でオンオフを検知できるほか、UIGuidedAccessRestrictionDelegate を実装すると、アプリ独自の「制限できる機能」をアクセスガイドのオプションに追加できます(実装は AppDelegate.swift)。")
            }
        }
        .navigationTitle("アクセスガイド")
        .onReceive(NotificationCenter.default.publisher(
            for: UIAccessibility.guidedAccessStatusDidChangeNotification)) { _ in
            reload()
        }
        .onReceive(NotificationCenter.default.publisher(
            for: .guidedAccessRestrictionDidChange)) { _ in
            reload()
        }
    }

    private func reload() {
        guidedAccessOn = UIAccessibility.isGuidedAccessEnabled
        restrictionDenied = UIAccessibility.guidedAccessRestrictionState(
            forIdentifier: AppDelegate.accountSettingsRestrictionID) == .deny
    }
}
