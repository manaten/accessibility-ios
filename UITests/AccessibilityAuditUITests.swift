import XCTest

// Accessibility Inspector の監査(Audit)をUIテストから自動実行する。
// performAccessibilityAudit は Xcode 15 / iOS 17 以降で利用可能。
//
// 実行方法は UITests/README.md を参照。
final class AccessibilityAuditUITests: XCTestCase {
    override func setUpWithError() throws {
        // 1件目の問題で止めず、すべての問題を検出する
        continueAfterFailure = true
    }

    // デモアプリの「監査サンプル」画面には、わざと問題を仕込んである。
    // このテストは失敗することで「監査が問題を検出できる」ことを確認できる。
    func test_監査サンプル画面のアクセシビリティ監査() throws {
        let app = XCUIApplication(bundleIdentifier: "com.example.accessibility-demo")
        app.launch()

        app.tabBars.buttons["基本"].tap()
        let link = app.buttons["audit-sample-link"]
        XCTAssert(link.waitForExistence(timeout: 5))
        link.tap()

        // 表示中の画面に対してアクセシビリティ監査を実行する
        try app.performAccessibilityAudit()
    }

    // 監査カテゴリを絞り、特定の検出を「誤検知」として無視する例
    func test_カテゴリ指定と誤検知の無視() throws {
        let app = XCUIApplication(bundleIdentifier: "com.example.accessibility-demo")
        app.launch()

        app.tabBars.buttons["基本"].tap()
        let link = app.buttons["audit-sample-link"]
        XCTAssert(link.waitForExistence(timeout: 5))
        link.tap()

        // Dynamic Type・タップ領域・コントラストのみ監査する
        try app.performAccessibilityAudit(for: [.dynamicType, .hitRegion, .contrast]) { issue in
            // デフォルトでは無視しない
            var shouldIgnore = false
            // 意図した表現などで誤検知だと判断した問題は、trueを返して無視できる
            if issue.element?.label == "コントラストが低いテキスト" {
                shouldIgnore = true
            }
            return shouldIgnore
        }
    }
}
