import SwiftUI

// 視覚サポート:「オン/オフラベル」への対応
// UIKit: UIAccessibility.isOnOffSwitchLabelsEnabled + onOffSwitchLabelsDidChangeNotification
struct OnOffLabelsDemoView: View {
    @State private var labelsEnabled = UIAccessibility.isOnOffSwitchLabelsEnabled
    @State private var simulate = false
    @State private var systemToggleOn = true
    @State private var customSwitchOn = true

    private var showsLabels: Bool { labelsEnabled || simulate }

    var body: some View {
        List {
            Section("現在の設定") {
                StatusRow(name: "オン/オフラベル", isOn: labelsEnabled)
                Toggle("オンの状態を再現する", isOn: $simulate)
            }

            Section("システム標準のスイッチ(自動対応)") {
                Toggle("通知を受け取る", isOn: $systemToggleOn)
            }

            Section("カスタムスイッチ(手動対応済み)") {
                HStack {
                    Text("ダークテーマ")
                    Spacer()
                    CustomSwitch(isOn: $customSwitchOn, showsLabels: showsLabels)
                }
            }

            Section("解説") {
                ExplanationText("「設定 > アクセシビリティ > 画面表示とテキストサイズ > オン/オフラベル」をオンにすると、スイッチに「|」(オン)と「○」(オフ)の記号が表示され、色が見分けにくくても状態が分かります。標準のスイッチは自動対応しますが、独自実装のスイッチは isOnOffSwitchLabelsEnabled を onOffSwitchLabelsDidChangeNotification で監視して、ラベルを自前で描画する必要があります。この手間を考えると、意味なくカスタムスイッチを作らないのが一番の対応です。")
            }
        }
        .navigationTitle("オン/オフラベル")
        .onReceive(NotificationCenter.default.publisher(
            for: UIAccessibility.onOffSwitchLabelsDidChangeNotification)) { _ in
            labelsEnabled = UIAccessibility.isOnOffSwitchLabelsEnabled
        }
    }
}

// 独自実装のスイッチ。showsLabels が true のとき |/○ ラベルを描画する
private struct CustomSwitch: View {
    @Binding var isOn: Bool
    let showsLabels: Bool

    var body: some View {
        ZStack(alignment: isOn ? .trailing : .leading) {
            Capsule()
                .fill(isOn ? Color.green : Color(uiColor: .systemGray4))
            Circle()
                .fill(Color.white)
                .frame(width: 26, height: 26)
                .padding(3)
                .shadow(radius: 1)
        }
        .frame(width: 52, height: 32)
        .overlay {
            if showsLabels {
                HStack {
                    if isOn {
                        Text("|")
                            .padding(.leading, 9)
                        Spacer()
                    } else {
                        Spacer()
                        Text("○")
                            .padding(.trailing, 7)
                    }
                }
                .font(.caption2.bold())
                .foregroundStyle(isOn ? Color.white : Color.secondary)
            }
        }
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.15)) {
                isOn.toggle()
            }
        }
        // VoiceOverにはトグルとして伝える
        .accessibilityLabel("ダークテーマ")
        .accessibilityValue(isOn ? "オン" : "オフ")
        .accessibilityAddTraits(.isButton)
        .accessibilityAction {
            isOn.toggle()
        }
    }
}
