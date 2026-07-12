import SwiftUI
import Combine

// すべてのアクセシビリティ設定の現在値を一覧表示するダッシュボード。
// 各 DidChangeNotification を購読していて、設定変更をリアルタイムに反映する。
struct StatusDashboardView: View {
    @State private var snapshot = StatusSnapshot.current()

    var body: some View {
        List {
            Section {
                Text("UIAccessibility の各プロパティの現在値です。「設定 > アクセシビリティ」で設定を変えると、変更通知を受け取ってリアルタイムに更新されます。")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }

            Section("視覚") {
                ForEach(snapshot.visual) { item in
                    StatusRow(name: item.name, isOn: item.isOn)
                }
                HStack {
                    Text("文字サイズ")
                    Spacer()
                    Text(snapshot.contentSizeCategory)
                        .font(.subheadline.bold())
                        .foregroundStyle(.secondary)
                }
                .accessibilityElement(children: .combine)
            }

            Section("身体") {
                ForEach(snapshot.motor) { item in
                    StatusRow(name: item.name, isOn: item.isOn)
                }
            }

            Section("聴覚") {
                ForEach(snapshot.hearing) { item in
                    StatusRow(name: item.name, isOn: item.isOn)
                }
                HStack {
                    Text("補聴器のペアリング")
                    Spacer()
                    Text(snapshot.hearingDevice)
                        .font(.subheadline.bold())
                        .foregroundStyle(.secondary)
                }
                .accessibilityElement(children: .combine)
            }

            Section("認知") {
                ForEach(snapshot.cognitive) { item in
                    StatusRow(name: item.name, isOn: item.isOn)
                }
            }
        }
        .navigationTitle("設定ステータス")
        .onAppear {
            snapshot = StatusSnapshot.current()
        }
        .onReceive(Self.updates) { _ in
            snapshot = StatusSnapshot.current()
        }
    }

    // 監視対象の変更通知(このリスト自体が本の内容の一覧になっている)
    private static let notificationNames: [Notification.Name] = [
        UIAccessibility.voiceOverStatusDidChangeNotification,
        UIAccessibility.boldTextStatusDidChangeNotification,
        UIAccessibility.onOffSwitchLabelsDidChangeNotification,
        UIAccessibility.reduceTransparencyStatusDidChangeNotification,
        UIAccessibility.darkerSystemColorsStatusDidChangeNotification,
        UIAccessibility.differentiateWithoutColorDidChangeNotification,
        UIAccessibility.invertColorsStatusDidChangeNotification,
        UIAccessibility.grayscaleStatusDidChangeNotification,
        UIAccessibility.reduceMotionStatusDidChangeNotification,
        UIAccessibility.buttonShapesEnabledStatusDidChangeNotification,
        UIAccessibility.speakSelectionStatusDidChangeNotification,
        UIAccessibility.speakScreenStatusDidChangeNotification,
        UIAccessibility.switchControlStatusDidChangeNotification,
        UIAccessibility.assistiveTouchStatusDidChangeNotification,
        UIAccessibility.shakeToUndoDidChangeNotification,
        UIAccessibility.monoAudioStatusDidChangeNotification,
        UIAccessibility.closedCaptioningStatusDidChangeNotification,
        UIAccessibility.hearingDevicePairedEarDidChangeNotification,
        UIAccessibility.guidedAccessStatusDidChangeNotification,
        UIContentSizeCategory.didChangeNotification,
    ]

    private static var updates: AnyPublisher<Notification, Never> {
        Publishers.MergeMany(
            notificationNames.map { NotificationCenter.default.publisher(for: $0) }
        )
        .receive(on: RunLoop.main)
        .eraseToAnyPublisher()
    }
}

// ある時点でのアクセシビリティ設定のまとめ
private struct StatusSnapshot {
    struct Item: Identifiable {
        let name: String
        let isOn: Bool
        var id: String { name }
    }

    let visual: [Item]
    let motor: [Item]
    let hearing: [Item]
    let cognitive: [Item]
    let contentSizeCategory: String
    let hearingDevice: String

    static func current() -> StatusSnapshot {
        StatusSnapshot(
            visual: [
                Item(name: "VoiceOver", isOn: UIAccessibility.isVoiceOverRunning),
                Item(name: "文字を太くする", isOn: UIAccessibility.isBoldTextEnabled),
                Item(name: "オン/オフラベル", isOn: UIAccessibility.isOnOffSwitchLabelsEnabled),
                Item(name: "透明度を下げる", isOn: UIAccessibility.isReduceTransparencyEnabled),
                Item(name: "コントラストを上げる", isOn: UIAccessibility.isDarkerSystemColorsEnabled),
                Item(name: "カラー以外で区別", isOn: UIAccessibility.shouldDifferentiateWithoutColor),
                Item(name: "色を反転", isOn: UIAccessibility.isInvertColorsEnabled),
                Item(name: "カラーフィルタ(グレースケール)", isOn: UIAccessibility.isGrayscaleEnabled),
                Item(name: "視差効果を減らす", isOn: UIAccessibility.isReduceMotionEnabled),
                Item(name: "ボタンの形", isOn: UIAccessibility.isButtonShapesEnabled),
                Item(name: "選択項目の読み上げ", isOn: UIAccessibility.isSpeakSelectionEnabled),
                Item(name: "画面の読み上げ", isOn: UIAccessibility.isSpeakScreenEnabled),
            ],
            motor: [
                Item(name: "スイッチコントロール", isOn: UIAccessibility.isSwitchControlRunning),
                Item(name: "AssistiveTouch", isOn: UIAccessibility.isAssistiveTouchRunning),
                Item(name: "シェイクで取り消し", isOn: UIAccessibility.isShakeToUndoEnabled),
            ],
            hearing: [
                Item(name: "モノラルオーディオ", isOn: UIAccessibility.isMonoAudioEnabled),
                Item(name: "クローズドキャプション+SDH", isOn: UIAccessibility.isClosedCaptioningEnabled),
            ],
            cognitive: [
                Item(name: "アクセスガイド", isOn: UIAccessibility.isGuidedAccessEnabled),
            ],
            contentSizeCategory: UIApplication.shared.preferredContentSizeCategory.rawValue
                .replacingOccurrences(of: "UICTContentSizeCategory", with: ""),
            hearingDevice: hearingDeviceText()
        )
    }

    private static func hearingDeviceText() -> String {
        let ear = UIAccessibility.hearingDevicePairedEar
        if ear.contains(.both) {
            return "両耳"
        } else if ear.contains(.left) {
            return "左耳"
        } else if ear.contains(.right) {
            return "右耳"
        } else {
            return "未接続"
        }
    }
}
