import SwiftUI
import Accessibility

// VoiceOver応用:Audio Graphs APIでチャートを「可聴化」する
// UIKit: AXChartプロトコルの accessibilityChartDescriptor
// SwiftUI: AXChartDescriptorRepresentable + .accessibilityChartDescriptor
struct AudioGraphDemoView: View {
    private let data: [SalesPoint] = [
        SalesPoint(label: "1月", month: 1, sales: 32),
        SalesPoint(label: "2月", month: 2, sales: 45),
        SalesPoint(label: "3月", month: 3, sales: 28),
        SalesPoint(label: "4月", month: 4, sales: 60),
        SalesPoint(label: "5月", month: 5, sales: 74),
        SalesPoint(label: "6月", month: 6, sales: 52),
        SalesPoint(label: "7月", month: 7, sales: 88),
    ]

    var body: some View {
        List {
            Section("月別売上(万円)") {
                barChart
                    .frame(height: 200)
                    .padding(.vertical, 8)
                    // チャート全体を1つの要素にして、オーディオグラフを添付する
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("月別売上の棒グラフ")
                    .accessibilityChartDescriptor(SalesChartDescriptor(data: data))
            }

            Section("試し方") {
                ExplanationText("VoiceOverをオンにしてグラフにフォーカスし、ローターを「オーディオグラフ」に合わせます。「グラフを再生」を選ぶと、値の高低が音のピッチ(高さ)で表現されます。「グラフの詳細」を開くと、各データ点の値を1つずつ確認することもできます。")
            }

            Section("解説") {
                ExplanationText("視覚的なチャートは、音声だけだと各数値を記憶しながら聞く必要があり把握が困難です。Audio Graphs APIを使うと、チャートの概形を音の高低で数秒のうちに把握でき、晴眼者が一目でグラフを読む体験に近づきます。UIKitでは AXChart プロトコルの accessibilityChartDescriptor を実装し、SwiftUIでは AXChartDescriptorRepresentable を作って .accessibilityChartDescriptor で紐付けます。軸(タイトル・範囲・値の読み上げ方)とデータ系列を定義するだけで利用できます。")
            }
        }
        .navigationTitle("オーディオグラフ")
    }

    // 手描きのシンプルな棒グラフ(見た目用。読み上げはChartDescriptorが担当)
    private var barChart: some View {
        HStack(alignment: .bottom, spacing: 10) {
            ForEach(data) { point in
                VStack(spacing: 4) {
                    Text("\(Int(point.sales))")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                    RoundedRectangle(cornerRadius: 3)
                        .fill(Color.blue)
                        .frame(height: CGFloat(point.sales) * 1.4)
                    Text(point.label)
                        .font(.caption2)
                }
                .frame(maxWidth: .infinity)
            }
        }
        .frame(maxHeight: .infinity, alignment: .bottom)
    }
}

// 1データ点(月と売上)
private struct SalesPoint: Identifiable {
    let label: String
    let month: Double
    let sales: Double

    var id: Double { month }
}

// チャートの情報をVoiceOverに伝えるディスクリプタ
private struct SalesChartDescriptor: AXChartDescriptorRepresentable {
    let data: [SalesPoint]

    func makeChartDescriptor() -> AXChartDescriptor {
        // X軸(タイトル・範囲・値の読み上げさせ方)
        let xAxis = AXNumericDataAxisDescriptor(
            title: "月",
            range: 1...7,
            gridlinePositions: [],
            valueDescriptionProvider: { value in
                "\(Int(value))月"
            }
        )

        // Y軸
        let yAxis = AXNumericDataAxisDescriptor(
            title: "売上(万円)",
            range: 0...100,
            gridlinePositions: [],
            valueDescriptionProvider: { value in
                "\(Int(value))万円"
            }
        )

        // データ系列(棒グラフなので連続性なし。折れ線グラフなら true)
        let series = AXDataSeriesDescriptor(
            name: "月別売上",
            isContinuous: false,
            dataPoints: data.map { point in
                AXDataPoint(
                    x: point.month,
                    y: point.sales,
                    additionalValues: [],
                    label: point.label
                )
            }
        )

        return AXChartDescriptor(
            title: "月別売上",
            summary: "1月から7月までの月別売上。7月が最も高く88万円。",
            xAxis: xAxis,
            yAxis: yAxis,
            additionalAxes: [],
            series: [series]
        )
    }
}
