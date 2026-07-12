import SwiftUI

// 身体サポート:スイッチコントロール・AssistiveTouch・シェイクで取り消し の検知
// UIKit: isSwitchControlRunning / isAssistiveTouchRunning / isShakeToUndoEnabled
struct MotorSupportDemoView: View {
    @State private var switchControl = UIAccessibility.isSwitchControlRunning
    @State private var assistiveTouch = UIAccessibility.isAssistiveTouchRunning
    @State private var shakeToUndo = UIAccessibility.isShakeToUndoEnabled
    @State private var simulateSwitchControl = false
    @State private var memoText = "打ち間違えたテキスト"

    private var timeoutExtended: Bool { switchControl || simulateSwitchControl }

    var body: some View {
        List {
            Section("現在の設定") {
                StatusRow(name: "スイッチコントロール", isOn: switchControl)
                StatusRow(name: "AssistiveTouch", isOn: assistiveTouch)
                StatusRow(name: "シェイクで取り消し", isOn: shakeToUndo)
                Toggle("スイッチコントロールを再現する", isOn: $simulateSwitchControl)
            }

            Section("タイムアウト延長のデモ") {
                HStack {
                    Text("セッションの有効時間")
                    Spacer()
                    Text(timeoutExtended ? "10分(延長済み)" : "3分")
                        .foregroundStyle(timeoutExtended ? Color.green : Color.secondary)
                }
                .accessibilityElement(children: .combine)

                if timeoutExtended {
                    Text("スイッチコントロールの利用を検知したため、操作のタイムアウトを延長しました。")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }

            Section("シェイクの代替手段のデモ") {
                TextField("メモ", text: $memoText)
                Button("入力を取り消す") {
                    memoText = ""
                }
            }

            Section("解説") {
                ExplanationText("スイッチコントロールでの操作は時間がかかるため、isSwitchControlRunning を switchControlStatusDidChangeNotification で監視し、認証などのタイムアウトを延長する対応が考えられます。AssistiveTouchのユーザーには複雑なジェスチャが難しいため、ジェスチャ専用機能には代替手段を用意します。シェイクによる取り消しも「シェイクで取り消し」がオフだと使えないため、シェイクはあくまでショートカットとし、ボタンなどでも同じ操作ができるようにしておきます。")
            }
        }
        .navigationTitle("操作サポートの検知")
        .onReceive(NotificationCenter.default.publisher(
            for: UIAccessibility.switchControlStatusDidChangeNotification)) { _ in
            switchControl = UIAccessibility.isSwitchControlRunning
        }
        .onReceive(NotificationCenter.default.publisher(
            for: UIAccessibility.assistiveTouchStatusDidChangeNotification)) { _ in
            assistiveTouch = UIAccessibility.isAssistiveTouchRunning
        }
        .onReceive(NotificationCenter.default.publisher(
            for: UIAccessibility.shakeToUndoDidChangeNotification)) { _ in
            shakeToUndo = UIAccessibility.isShakeToUndoEnabled
        }
    }
}
