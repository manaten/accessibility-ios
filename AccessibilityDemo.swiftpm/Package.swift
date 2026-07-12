// swift-tools-version: 5.8

// このファイルはアプリの設定(名前・アイコン・対応OSなど)を定義します。
// Swift Playgrounds / Xcode の「App Playground」形式です。

import PackageDescription
import AppleProductTypes

let package = Package(
    name: "AccessibilityDemo",
    platforms: [
        .iOS("16.0")
    ],
    products: [
        .iOSApplication(
            name: "AccessibilityDemo",
            targets: ["AppModule"],
            bundleIdentifier: "com.example.accessibility-demo",
            teamIdentifier: "",
            displayVersion: "1.0",
            bundleVersion: "1",
            // アイコンは Xcode のプロジェクト設定画面からいつでも変更できます
            appIcon: .placeholder(icon: .barChart),
            accentColor: .presetColor(.blue),
            supportedDeviceFamilies: [
                .pad,
                .phone
            ],
            supportedInterfaceOrientations: [
                .portrait,
                .landscapeRight,
                .landscapeLeft,
                .portraitUpsideDown(.when(deviceFamilies: [.pad]))
            ]
        )
    ],
    targets: [
        .executableTarget(
            name: "AppModule",
            path: "."
        )
    ]
)
