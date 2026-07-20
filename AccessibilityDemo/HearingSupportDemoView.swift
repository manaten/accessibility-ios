import SwiftUI

// 聴覚サポート:補聴器のペアリング検知と「モノラルオーディオ」への対応
// UIKit: hearingDevicePairedEar / isMonoAudioEnabled
struct HearingSupportDemoView: View {
    @State private var pairedEar = UIAccessibility.hearingDevicePairedEar
    @State private var monoAudio = UIAccessibility.isMonoAudioEnabled
    @State private var simulateMono = false

    private var isMono: Bool { monoAudio || simulateMono }

    var body: some View {
        List {
            Section("現在の設定") {
                HStack {
                    Text("補聴器のペアリング")
                    Spacer()
                    Text(pairedEarText)
                        .font(.subheadline.bold())
                        .foregroundStyle(.secondary)
                }
                .accessibilityElement(children: .combine)

                StatusRow(name: "モノラルオーディオ", isOn: monoAudio)
                Toggle("モノラルオーディオを再現する", isOn: $simulateMono)
            }

            Section("音の出力イメージ") {
                HStack(spacing: 40) {
                    if isMono {
                        speaker(label: "L + R", caption: "同じ音")
                    } else {
                        speaker(label: "L", caption: "足音(左)")
                        speaker(label: "R", caption: "環境音(右)")
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
            }

            Section("解説") {
                ExplanationText("片耳だけで聴いているユーザーには、左右で異なる音を鳴らすステレオ表現(ゲームで敵の足音を左右で表すなど)が伝わりません。「設定 > アクセシビリティ > オーディオ/ビジュアル > モノラルオーディオ」を isMonoAudioEnabled と monoAudioStatusDidChangeNotification で監視し、音の方向に頼らない代替表現を提供します。また hearingDevicePairedEar と hearingDevicePairedEarDidChangeNotification で補聴器(MFiヒアリングデバイス)のペアリング状態を検知でき、補聴器向けのUXがある場合はその切り替えに使えます。")
            }
        }
        .navigationTitle("補聴器とモノラル")
        .onReceive(NotificationCenter.default.publisher(
            for: UIAccessibility.hearingDevicePairedEarDidChangeNotification)) { _ in
            pairedEar = UIAccessibility.hearingDevicePairedEar
        }
        .onReceive(NotificationCenter.default.publisher(
            for: UIAccessibility.monoAudioStatusDidChangeNotification)) { _ in
            monoAudio = UIAccessibility.isMonoAudioEnabled
        }
    }

    private var pairedEarText: String {
        if pairedEar.contains(.both) {
            return "両耳"
        } else if pairedEar.contains(.left) {
            return "左耳"
        } else if pairedEar.contains(.right) {
            return "右耳"
        } else {
            return "未接続"
        }
    }

    private func speaker(label: String, caption: String) -> some View {
        VStack(spacing: 4) {
            Image(systemName: "speaker.wave.2.fill")
                .font(.title2)
            Text(label)
                .font(.headline)
            Text(caption)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .combine)
    }
}
