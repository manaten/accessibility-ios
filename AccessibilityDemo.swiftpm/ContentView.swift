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
                LabelDemoView()
            }
            .tabItem {
                Label("ラベル", systemImage: "tag")
            }

            NavigationStack {
                GroupingDemoView()
            }
            .tabItem {
                Label("グループ化", systemImage: "square.on.square")
            }

            NavigationStack {
                DynamicTypeDemoView()
            }
            .tabItem {
                Label("文字サイズ", systemImage: "textformat.size")
            }

            NavigationStack {
                ColorContrastDemoView()
            }
            .tabItem {
                Label("色", systemImage: "paintpalette")
            }
        }
    }
}
