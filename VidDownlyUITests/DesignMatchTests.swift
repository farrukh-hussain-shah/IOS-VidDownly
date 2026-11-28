import XCTest

final class DesignMatchTests: XCTestCase {
    private var app: XCUIApplication!

    override func setUp() {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launchArguments = ["-resetState"]
        app.launch()
    }

    func testEnglishScreensAgainstFigma() {
        let start = app.buttons["splash.getStarted"]
        XCTAssertTrue(start.waitForExistence(timeout: 25))
        pause(0.5)
        start.tap()

        let english = app.buttons["language.en"]
        let done = app.buttons["language.done"]
        XCTAssertTrue(english.waitForExistence(timeout: 5))
        pause(1)
        snap("01_language")

        english.tap()
        XCTAssertTrue(done.isEnabled)
        pause(0.5)
        snap("02_language_selected")
        done.tap()

        for page in 0..<3 {
            let next = app.buttons["onboarding.next.\(page)"]
            XCTAssertTrue(next.waitForExistence(timeout: 5))
            pause(1)
            snap("0\(page + 3)_onboarding_\(page + 1)")
            next.tap()
        }

        let settings = app.buttons["home.settings"]
        XCTAssertTrue(settings.waitForExistence(timeout: 5))
        pause(1.5)
        snap("06_home")

        app.buttons["tab.in_progress"].tap()
        XCTAssertTrue(app.buttons["empty.howTo"].waitForExistence(timeout: 3))
        pause(0.8)
        snap("07_in_progress")

        app.buttons["tab.video_player"].tap()
        XCTAssertTrue(app.buttons["filter.All"].waitForExistence(timeout: 3))
        pause(0.8)
        snap("08_player")

        app.buttons["tab.home"].tap()
        XCTAssertTrue(settings.waitForExistence(timeout: 3))
        settings.tap()
        XCTAssertTrue(app.buttons["incognito_mode.toggle"].waitForExistence(timeout: 5))
        pause(1)
        snap("09_settings")
        goBack(to: "website.facebook")

        app.buttons["website.facebook"].tap()
        XCTAssertTrue(app.buttons["platform.generateTags"].waitForExistence(timeout: 5))
        pause(1)
        snap("10_platform_facebook")

        app.buttons["platform.generateTags"].tap()
        let generate = app.buttons["generate.button"]
        XCTAssertTrue(generate.waitForExistence(timeout: 5))
        pause(1)
        snap("11_generate_tags")

        let caption = app.textViews["generate.caption"]
        caption.tap()
        caption.typeText("Had a Great Journey")
        app.staticTexts["What is your Facebook caption about?"].tap()
        pause(0.5)
        generate.tap()
        XCTAssertTrue(app.buttons["generate.regenerate"].waitForExistence(timeout: 6))
        pause(1)
        snap("12_generate_tags_result")
    }

    private func goBack(to identifier: String) {
        let target = app.buttons[identifier]
        for _ in 0..<2 {
            let back = app.buttons["back"]
            if back.waitForExistence(timeout: 3) {
                pause(0.4)
                back.tap()
            }
            if target.waitForExistence(timeout: 3) { return }
        }
        XCTFail("Could not go back to \(identifier)")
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
