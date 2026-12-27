import XCTest

final class StartupTests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    func testColdLaunchAndRelaunchShowMonitorHomepage() {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(zh-Hans)", "-AppleLocale", "zh_CN"]
        app.launch()
        XCTAssertTrue(app.staticTexts["蜂窝监测"].waitForExistence(timeout: 20))
        XCTAssertTrue(app.buttons["开启悬浮监测"].exists)
        XCTAssertEqual(app.state, .runningForeground)
        app.terminate()
        app.launch()
        XCTAssertTrue(app.staticTexts["蜂窝监测"].waitForExistence(timeout: 20))
    }
}
