import SwiftUI

// デモ4:色だけに頼らない情報伝達と、十分なコントラスト
struct ColorContrastDemoView: View {
    @State private var mode: ExampleMode = .bad

    private let services = [
        ServiceStatus(name: "Webサイト", isHealthy: true),
        ServiceStatus(name: "APIサーバー", isHealthy: false),
        ServiceStatus(name: "データベース", isHealthy: true),
    ]

    var body: some View {
        List {
            Section {
                ModePicker(mode: $mode)
            }

            Section("サービス稼働状況") {
                ForEach(services) { service in
                    ServiceStatusRow(service: service, mode: mode)
                }
            }

            Section("テキストのコントラスト") {
                if mode == .bad {
                    Text("この注意書きはコントラストが低く、屋外や弱視の方には読めないことがあります。")
                        .font(.footnote)
                        .foregroundStyle(Color(white: 0.78))
                } else {
                    Text("この注意書きは十分なコントラストがあり、多くの人が読めます。")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }

            Section("解説") {
                if mode == .bad {
                    ExplanationText("正常/異常を丸の色だけで表しているため、色覚特性によっては区別できず、VoiceOverでは状態がまったく読み上げられません。注意書きのコントラスト比も約1.5:1しかありません(WCAGの基準は4.5:1以上)。")
                } else {
                    ExplanationText("色に加えてアイコンの形とテキストでも状態を伝えているため、色が区別できなくても、VoiceOverでも状態がわかります。「設定 > アクセシビリティ > 画面表示とテキストサイズ > 色を使わずに区別」をオンにしている人にも伝わる形です。")
                }
            }
        }
        .navigationTitle("色とコントラスト")
    }
}

struct ServiceStatus: Identifiable {
    let id = UUID()
    let name: String
    let isHealthy: Bool
}

private struct ServiceStatusRow: View {
    let service: ServiceStatus
    let mode: ExampleMode

    var body: some View {
        HStack {
            Text(service.name)
            Spacer()
            if mode == .bad {
                // 悪い例:色だけで状態を表す(VoiceOverには何も伝わらない)
                Circle()
                    .fill(service.isHealthy ? .green : .red)
                    .frame(width: 12, height: 12)
            } else {
                // 良い例:色 + アイコンの形 + テキストで状態を表す
                HStack(spacing: 4) {
                    Image(systemName: service.isHealthy
                          ? "checkmark.circle.fill"
                          : "exclamationmark.triangle.fill")
                    Text(service.isHealthy ? "正常" : "障害発生中")
                }
                .font(.subheadline)
                .foregroundStyle(service.isHealthy ? .green : .red)
            }
        }
        // 行全体を1要素にまとめて「サービス名、状態」と読み上げる
        .accessibilityElement(children: .combine)
        .accessibilityLabel(accessibilityText)
    }

    private var accessibilityText: String {
        if mode == .bad {
            // 悪い例:状態が読み上げに含まれない状況を再現
            return service.name
        } else {
            return "\(service.name)、\(service.isHealthy ? "正常" : "障害発生中")"
        }
    }
}
