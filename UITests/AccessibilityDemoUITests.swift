import XCTest

// accessibilityIdentifier を使って要素を取得し、
// タップ領域のサイズとラベルを検証するUIテスト。
//
// AccessibilityDemo.xcodeproj を開き、シミュレータを選んで
// Cmd + U を押すだけで実行できる。
final class AccessibilityDemoUITests: XCTestCase {
    private var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }

    func test_ボタンのサイズとラベルを検証する() throws {
        // 「基本」タブ →「UIテスト用サンプル」画面へ遷移
        app.tabBars.buttons["基本"].tap()
        let link = app.buttons["ui-test-sample-link"]
        XCTAssert(link.waitForExistence(timeout: 5))
        link.tap()

        // accessibilityIdentifierで要素を取得する
        let myButton = app.buttons["My Button"]
        let myImage = app.images["My Image"]
        XCTAssert(myButton.waitForExistence(timeout: 5))

        // ボタンが44pt x 44pt以上のサイズであることを確認
        XCTAssert(myButton.frame.size.height >= 44)
        XCTAssert(myButton.frame.size.width >= 44)

        // ラベルが正しくセットされていることを確認
        XCTAssertEqual(myButton.label, "my button label")
        XCTAssertEqual(myImage.label, "my image label")
    }
}
