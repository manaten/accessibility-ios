import SwiftUI

// 画面下部のタブで各デモ画面を切り替えるルート画面
struct ContentView: View {
    var body: some View {
        TabView {
            NavigationStack {
                GuideView()
            }
            .tabItem {
                Label("はじめに", systemImage: "book")
            }

            NavigationStack {
                BasicsListView()
            }
            .tabItem {
                Label("基本", systemImage: "checkmark.seal")
            }

            NavigationStack {
                VisualSupportListView()
            }
            .tabItem {
                Label("視覚", systemImage: "eye")
            }

            NavigationStack {
                OtherSupportListView()
            }
            .tabItem {
                // タブバーに収まるよう短い名前にする(画面タイトルは「身体・聴覚・認知」)
                Label("その他", systemImage: "hand.raised")
            }

            NavigationStack {
                StatusDashboardView()
            }
            .tabItem {
                Label("ステータス", systemImage: "gauge")
            }
        }
    }
}

// 基本編:VoiceOver対応などの基礎デモ一覧
struct BasicsListView: View {
    var body: some View {
        List {
            Section("基本") {
                NavigationLink("ラベルとタップ領域") { LabelDemoView() }
                NavigationLink("グループ化") { GroupingDemoView() }
                NavigationLink("文字サイズ(Dynamic Type)") { DynamicTypeDemoView() }
                NavigationLink("色とコントラスト") { ColorContrastDemoView() }
            }
            Section("VoiceOver応用") {
                NavigationLink("ポストの読み上げ最適化") { PostCellDemoView() }
                NavigationLink("見出しジャンプ") { HeaderNavigationDemoView() }
                NavigationLink("オーディオグラフ") { AudioGraphDemoView() }
            }
            Section("テスト") {
                NavigationLink("監査用サンプル画面") { AuditSampleView() }
                    // UIテストから画面遷移するためのID
                    .accessibilityIdentifier("audit-sample-link")
                NavigationLink("UIテスト用サンプル") { UITestSampleView() }
                    .accessibilityIdentifier("ui-test-sample-link")
            }
        }
        .navigationTitle("基本")
    }
}

// 視覚サポート編のデモ一覧
struct VisualSupportListView: View {
    var body: some View {
        List {
            Section("文字") {
                NavigationLink("太字テキスト") { BoldTextDemoView() }
                NavigationLink("カスタムフォントとDynamic Type") { CustomFontDemoView() }
            }
            Section("表示") {
                NavigationLink("透明度を下げる") { ReduceTransparencyDemoView() }
                NavigationLink("ダークモードとコントラスト") { AdaptiveColorDemoView() }
                NavigationLink("カラー以外での区別") { DifferentiateWithoutColorDemoView() }
                NavigationLink("色の反転") { InvertColorsDemoView() }
                NavigationLink("視差効果を減らす") { ReduceMotionDemoView() }
            }
            Section("その他") {
                NavigationLink("オン/オフラベル") { OnOffLabelsDemoView() }
                NavigationLink("読み上げ機能の検知") { SpeakStatusDemoView() }
                NavigationLink("ズームへのフォーカス通知") { ZoomDemoView() }
            }
        }
        .navigationTitle("視覚サポート")
    }
}

// 身体・聴覚・認知サポート編のデモ一覧
struct OtherSupportListView: View {
    var body: some View {
        List {
            Section("身体サポート") {
                NavigationLink("音声コントロール") { VoiceControlDemoView() }
                NavigationLink("スイッチコントロールなどの検知") { MotorSupportDemoView() }
            }
            Section("聴覚サポート") {
                NavigationLink("字幕(クローズドキャプション)") { CaptionsDemoView() }
                NavigationLink("補聴器とモノラルオーディオ") { HearingSupportDemoView() }
            }
            Section("認知サポート") {
                NavigationLink("アクセスガイド") { GuidedAccessDemoView() }
            }
        }
        .navigationTitle("身体・聴覚・認知")
    }
}
