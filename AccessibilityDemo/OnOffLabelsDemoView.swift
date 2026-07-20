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

// 独自実装のスイッチ。showsLabels が true のとき |/○ ラベルを描画する。
// 標準のUISwitchと見分けが付くよう、あえて独自の意匠にしている。
private struct CustomSwitch: View {
    @Binding var isOn: Bool
    let showsLabels: Bool

    var body: some View {
        ZStack(alignment: isOn ? .trailing : .leading) {
            // トラック:カプセルではなく角丸四角 + グラデーション
            RoundedRectangle(cornerRadius: 10)
                .fill(
                    isOn
                        ? AnyShapeStyle(LinearGradient(
                            colors: [.indigo, .purple],
                            startPoint: .leading,
                            endPoint: .trailing))
                        : AnyShapeStyle(Color(uiColor: .systemGray5))
                )
            RoundedRectangle(cornerRadius: 10)
                .strokeBorder(Color.secondary.opacity(0.4), lineWidth: 1)

            // ノブ:丸ではなく角丸四角で、テーマのアイコン入り
            RoundedRectangle(cornerRadius: 7)
                .fill(Color.white)
                .frame(width: 30, height: 30)
                .overlay {
                    Image(systemName: isOn ? "moon.fill" : "sun.max.fill")
                        .font(.system(size: 14))
                        .foregroundStyle(isOn ? Color.indigo : Color.orange)
                }
                .padding(3)
                .shadow(radius: 1, y: 1)
        }
        .frame(width: 68, height: 36)
        .overlay {
            if showsLabels {
                HStack {
                    if isOn {
                        Text("|")
                            .foregroundStyle(Color.white)
                            .padding(.leading, 13)
                        Spacer()
                    } else {
                        Spacer()
                        Text("○")
                            .foregroundStyle(Color.secondary)
                            .padding(.trailing, 11)
                    }
                }
                .font(.caption.bold())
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
