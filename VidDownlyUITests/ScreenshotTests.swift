import XCTest

final class ScreenshotTests: XCTestCase {
    private var app: XCUIApplication!

    override func setUp() {
        continueAfterFailure = false
        app = XCUIApplication()
    }

    func test01EnglishFlow() {
        launch(arguments: ["-resetState"])

        snap("en_01_splash_loading")
        passSplash()

        let done = app.buttons["language.done"]
        XCTAssertTrue(done.waitForExistence(timeout: 5))
        XCTAssertFalse(done.isEnabled)
        snap("en_02_language")

        app.buttons["language.en"].tap()
        XCTAssertTrue(done.isEnabled)
        snap("en_03_language_selected")
        done.tap()

        walkOnboarding(prefix: "en")

        XCTAssertTrue(app.buttons["home.settings"].waitForExistence(timeout: 5))
        pause(1)
        snap("en_07_home")

        app.buttons["home.exploreArrow"].tap()
        pause(1)
        snap("en_08_home_websites_scrolled")

        let overlayToggle = app.buttons["home.overlayToggle"]
        XCTAssertEqual(overlayToggle.value as? String, "off")
        overlayToggle.tap()
        XCTAssertEqual(overlayToggle.value as? String, "on")
        XCTAssertTrue(app.descendants(matching: .any)["home.floatingDownload"].waitForExistence(timeout: 2))
        snap("en_09_home_overlay_on")
        overlayToggle.tap()

        app.buttons["tab.in_progress"].tap()
        pause(0.5)
        snap("en_10_tab_progress")
        app.buttons["tab.video_player"].tap()
        pause(0.5)
        snap("en_11_tab_player")
        app.buttons["tab.home"].tap()

        app.buttons["home.settings"].tap()
        let incognito = app.buttons["incognito_mode.toggle"]
        XCTAssertTrue(incognito.waitForExistence(timeout: 5))
        pause(1)
        snap("en_12_settings")

        incognito.tap()
        XCTAssertEqual(incognito.value as? String, "on")
        XCTAssertTrue(app.descendants(matching: .any)["toast"].waitForExistence(timeout: 2))
        snap("en_13_settings_incognito_on")

        app.scrollViews["settings.list"].swipeUp()
        pause(1)
        let wifi = app.buttons["download_wifi_only.toggle"]
        wifi.tap()
        XCTAssertEqual(wifi.value as? String, "on")
        pause(0.3)
        snap("en_14_settings_bottom_wifi_on")

        app.terminate()
        launch(arguments: [])
        passSplash()
        XCTAssertTrue(app.buttons["home.settings"].waitForExistence(timeout: 5))
        app.buttons["home.settings"].tap()
        XCTAssertTrue(app.buttons["incognito_mode.toggle"].waitForExistence(timeout: 5))
        XCTAssertEqual(app.buttons["incognito_mode.toggle"].value as? String, "on")
        XCTAssertEqual(app.buttons["download_wifi_only.toggle"].value as? String, "on")
    }

    func test02ArabicFlow() {
        launch(arguments: ["-resetState"])
        passSplash()

        XCTAssertTrue(app.buttons["language.ar"].waitForExistence(timeout: 5))
        app.buttons["language.ar"].tap()
        app.buttons["language.done"].tap()

        walkOnboarding(prefix: "ar")

        XCTAssertTrue(app.buttons["home.settings"].waitForExistence(timeout: 5))
        pause(1)
        snap("ar_07_home")

        app.buttons["home.settings"].tap()
        XCTAssertTrue(app.buttons["incognito_mode.toggle"].waitForExistence(timeout: 5))
        pause(1)
        snap("ar_12_settings")
    }

    func test03ChangeLanguageFromSettings() {
        launch(arguments: ["-resetState"])
        passSplash()
        app.buttons["language.en"].tap()
        app.buttons["language.done"].tap()
        walkOnboarding(prefix: nil)

        XCTAssertTrue(app.buttons["home.settings"].waitForExistence(timeout: 5))
        app.buttons["home.settings"].tap()
        let languageRow = app.buttons["settings.language"]
        XCTAssertTrue(languageRow.waitForExistence(timeout: 5))
        languageRow.tap()

        XCTAssertTrue(app.buttons["back"].waitForExistence(timeout: 5))
        snap("ur_01_language_from_settings")
        app.scrollViews.firstMatch.swipeUp()
        app.buttons["language.ur"].tap()
        app.buttons["language.done"].tap()

        XCTAssertTrue(app.buttons["home.settings"].waitForExistence(timeout: 5))
        pause(1)
        snap("ur_02_home")
        app.buttons["home.settings"].tap()
        XCTAssertTrue(app.buttons["incognito_mode.toggle"].waitForExistence(timeout: 5))
        pause(1)
        snap("ur_03_settings")
    }

    private func launch(arguments: [String]) {
        app.launchArguments = arguments
        app.launch()
    }

    private func passSplash() {
        let start = app.buttons["splash.getStarted"]
        XCTAssertTrue(start.waitForExistence(timeout: 25))
        pause(0.5)
        if app.launchArguments.contains("-resetState") {
            snap("splash_ready")
        }
        start.tap()
    }

    private func walkOnboarding(prefix: String?) {
        for page in 0..<3 {
            let next = app.buttons["onboarding.next.\(page)"]
            XCTAssertTrue(next.waitForExistence(timeout: 5))
            pause(0.8)
            if let prefix {
                snap("\(prefix)_0\(page + 4)_onboarding_\(page + 1)")
            }
            next.tap()
        }
    }

    private func pause(_ seconds: TimeInterval) {
        Thread.sleep(forTimeInterval: seconds)
    }

    private func snap(_ name: String) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
