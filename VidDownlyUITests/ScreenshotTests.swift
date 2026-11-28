import XCTest

final class ScreenshotTests: XCTestCase {
    private var app: XCUIApplication!

    override func setUp() {
        continueAfterFailure = false
        app = XCUIApplication()
    }

    func test01MainFlow() {
        launch(arguments: ["-resetState"])
        snap("en_01_splash_loading")
        passSplash(snapName: "en_01b_splash_ready")

        let done = app.buttons["language.done"]
        XCTAssertTrue(done.waitForExistence(timeout: 5))
        XCTAssertFalse(done.isEnabled)
        snap("en_02_language")

        app.buttons["language.en"].tap()
        XCTAssertTrue(done.isEnabled)
        snap("en_03_language_selected")
        done.tap()

        walkOnboarding(snapPrefix: "en")

        XCTAssertTrue(app.buttons["home.settings"].waitForExistence(timeout: 5))
        pause(1)
        snap("en_07_home")

        let overlayToggle = app.buttons["home.overlayToggle"]
        XCTAssertEqual(overlayToggle.value as? String, "off")
        overlayToggle.tap()
        XCTAssertEqual(overlayToggle.value as? String, "on")
        XCTAssertTrue(app.descendants(matching: .any)["home.floatingDownload"].waitForExistence(timeout: 2))
        snap("en_09_home_overlay_on")
        overlayToggle.tap()

        app.buttons["home.exploreArrow"].tap()
        pause(1)
        snap("en_08_home_websites_scrolled")

        app.buttons["tab.in_progress"].tap()
        XCTAssertTrue(app.buttons["empty.howTo"].waitForExistence(timeout: 3))
        pause(0.5)
        snap("en_10_tab_progress")
        app.buttons["empty.howTo"].tap()
        pause(1)
        snap("en_10b_how_to_sheet")
        app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.15)).tap()
        pause(1)

        app.buttons["tab.video_player"].tap()
        XCTAssertTrue(app.buttons["filter.Facebook"].waitForExistence(timeout: 3))
        app.buttons["filter.Facebook"].tap()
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
        XCTAssertTrue(app.staticTexts["toast"].waitForExistence(timeout: 2))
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
        passSplash(snapName: nil)
        XCTAssertTrue(app.buttons["home.settings"].waitForExistence(timeout: 5))
        app.buttons["home.settings"].tap()
        XCTAssertTrue(app.buttons["incognito_mode.toggle"].waitForExistence(timeout: 5))
        XCTAssertEqual(app.buttons["incognito_mode.toggle"].value as? String, "on")
        XCTAssertEqual(app.buttons["download_wifi_only.toggle"].value as? String, "on")
    }

    func test02LanguagePreview() {
        launch(arguments: ["-resetState"])
        passSplash(snapName: nil)

        let title = app.staticTexts["language.title"]
        XCTAssertTrue(title.waitForExistence(timeout: 5))
        XCTAssertEqual(title.label, "Choose the Language:")

        let expected: [(String, String)] = [
            ("ar", "اختر اللغة:"),
            ("es", "Elige el idioma:"),
            ("hi", "भाषा चुनें:"),
            ("pt-PT", "Escolha o idioma:"),
            ("ru", "Выберите язык:"),
            ("zh-Hans", "选择语言："),
            ("de", "Sprache wählen:"),
            ("ur", "زبان منتخب کریں:")
        ]

        for (code, text) in expected {
            let row = app.buttons["language.\(code)"]
            if !row.isHittable { app.scrollViews.firstMatch.swipeUp() }
            row.tap()
            XCTAssertTrue(app.staticTexts[text].waitForExistence(timeout: 2), "title for \(code)")
            pause(0.4)
            snap("lang_\(code)")
        }

        app.buttons["language.done"].tap()
        let next = app.buttons["onboarding.next.0"]
        XCTAssertTrue(next.waitForExistence(timeout: 5))
        XCTAssertEqual(next.label, "اگلا")
        pause(0.8)
        snap("lang_after_done_onboarding_ur")
    }

    func test04AppWideLanguages() {
        launch(arguments: ["-resetState"])
        passSplash(snapName: nil)
        let english = app.buttons["language.en"]
        XCTAssertTrue(english.waitForExistence(timeout: 5))
        pause(0.8)
        english.tap()
        app.buttons["language.done"].tap()
        walkOnboarding(snapPrefix: nil)

        let expected: [(String, String)] = [
            ("ar", "الرئيسية"),
            ("es", "Inicio"),
            ("hi", "होम"),
            ("pt-PT", "Início"),
            ("ru", "Главная"),
            ("zh-Hans", "主页"),
            ("de", "Startseite"),
            ("ur", "ہوم"),
            ("en", "Home")
        ]

        for (code, homeLabel) in expected {
            switchLanguage(to: code)

            let homeTab = app.buttons["tab.home"]
            XCTAssertTrue(homeTab.waitForExistence(timeout: 5))
            XCTAssertEqual(homeTab.label, homeLabel, "home tab for \(code)")
            pause(0.8)
            snap("app_\(code)_1_home")

            app.buttons["home.settings"].tap()
            XCTAssertTrue(app.buttons["incognito_mode.toggle"].waitForExistence(timeout: 5))
            pause(0.8)
            snap("app_\(code)_2_settings")
            goBack(to: "website.facebook")

            app.buttons["website.facebook"].tap()
            XCTAssertTrue(app.buttons["platform.generateTags"].waitForExistence(timeout: 5))
            pause(0.8)
            snap("app_\(code)_3_platform")
            app.buttons["platform.generateTags"].tap()
            XCTAssertTrue(app.buttons["generate.button"].waitForExistence(timeout: 5))
            pause(0.8)
            snap("app_\(code)_4_generate")
            goBack(to: "platform.generateTags")
            goBack(to: "home.settings")
        }
    }

    private func switchLanguage(to code: String) {
        let settings = app.buttons["home.settings"]
        XCTAssertTrue(settings.waitForExistence(timeout: 5))
        settings.tap()
        let languageRow = app.buttons["settings.language"]
        XCTAssertTrue(languageRow.waitForExistence(timeout: 5))
        languageRow.tap()
        let row = app.buttons["language.\(code)"]
        XCTAssertTrue(row.waitForExistence(timeout: 5))
        pause(0.5)
        if !row.isHittable {
            app.scrollViews.firstMatch.swipeUp()
            pause(0.5)
        }
        row.tap()
        app.buttons["language.done"].tap()
    }

    func test03PlatformFlow() {
        launch(arguments: ["-resetState"])
        passSplash(snapName: nil)
        let english = app.buttons["language.en"]
        XCTAssertTrue(english.waitForExistence(timeout: 5))
        pause(0.8)
        english.tap()
        let done = app.buttons["language.done"]
        XCTAssertTrue(done.waitForExistence(timeout: 2))
        XCTAssertTrue(done.isEnabled)
        done.tap()
        walkOnboarding(snapPrefix: nil)

        XCTAssertTrue(app.buttons["website.facebook"].waitForExistence(timeout: 5))
        app.buttons["website.facebook"].tap()
        let download = app.buttons["platform.download"]
        XCTAssertTrue(download.waitForExistence(timeout: 5))
        pause(1)
        snap("pf_01_facebook")

        download.tap()
        XCTAssertTrue(app.staticTexts["toast"].waitForExistence(timeout: 2))
        snap("pf_02_empty_link_toast")

        let field = app.textFields["platform.linkField"]
        field.tap()
        field.typeText("https://example.com/video/1\n")
        download.tap()
        XCTAssertTrue(app.staticTexts["toast"].waitForExistence(timeout: 3))
        snap("pf_03_invalid_link_toast")

        field.tap()
        field.typeText(String(repeating: XCUIKeyboardKey.delete.rawValue, count: 40))
        field.typeText("https://www.facebook.com/watch?v=12345\n")
        download.tap()
        XCTAssertTrue(app.descendants(matching: .any)["loadingDialog"].waitForExistence(timeout: 2))
        snap("pf_04_fetching_video")
        pause(3)

        app.buttons["platform.generateTags"].tap()
        let generate = app.buttons["generate.button"]
        XCTAssertTrue(generate.waitForExistence(timeout: 5))
        XCTAssertFalse(generate.isEnabled)
        pause(0.5)
        snap("gen_01_tags_empty")

        let caption = app.textViews["generate.caption"]
        caption.tap()
        caption.typeText("Had a Great Journey")
        app.staticTexts["What is your Facebook caption about?"].tap()
        pause(0.5)
        XCTAssertTrue(generate.isEnabled)
        snap("gen_02_tags_filled")

        generate.tap()
        _ = app.descendants(matching: .any)["generate.loading"].waitForExistence(timeout: 1)
        snap("gen_03_tags_generating")
        XCTAssertTrue(app.buttons["generate.regenerate"].waitForExistence(timeout: 5))
        pause(0.5)
        snap("gen_04_tags_result")
        app.buttons["generate.copy"].tap()
        XCTAssertTrue(app.staticTexts["toast"].waitForExistence(timeout: 2))
        app.buttons["generate.regenerate"].tap()
        XCTAssertTrue(app.buttons["generate.regenerate"].waitForExistence(timeout: 5))
        goBack(to: "platform.generatePosts")

        app.buttons["platform.generatePosts"].tap()
        XCTAssertTrue(app.buttons["generate.button"].waitForExistence(timeout: 5))
        app.descendants(matching: .any)["tone.friendly"].tap()
        let postCaption = app.textViews["generate.caption"]
        postCaption.tap()
        postCaption.typeText("Tour Post")
        app.staticTexts["What is your Facebook caption about?"].tap()
        pause(0.5)
        snap("gen_05_posts_filled")
        app.buttons["generate.button"].tap()
        XCTAssertTrue(app.buttons["generate.regenerate"].waitForExistence(timeout: 5))
        pause(0.5)
        snap("gen_06_posts_result")
        goBack(to: "platform.browse")

        app.buttons["platform.browse"].tap()
        XCTAssertTrue(app.descendants(matching: .any)["browser.address"].waitForExistence(timeout: 5))
        pause(5)
        snap("pf_05_browse_facebook")
        goBack(to: "platform.generateTags")
        goBack(to: "website.instagram")

        app.buttons["website.instagram"].tap()
        XCTAssertTrue(app.buttons["platform.download"].waitForExistence(timeout: 5))
        pause(1)
        snap("pf_06_instagram")
        goBack(to: "website.saver")

        app.buttons["website.saver"].tap()
        XCTAssertTrue(app.staticTexts["toast"].waitForExistence(timeout: 2))
    }

    private func launch(arguments: [String]) {
        app.launchArguments = arguments
        app.launch()
    }

    private func passSplash(snapName: String?) {
        let start = app.buttons["splash.getStarted"]
        XCTAssertTrue(start.waitForExistence(timeout: 25))
        pause(0.5)
        if let snapName { snap(snapName) }
        start.tap()
    }

    private func walkOnboarding(snapPrefix: String?) {
        for page in 0..<3 {
            let next = app.buttons["onboarding.next.\(page)"]
            XCTAssertTrue(next.waitForExistence(timeout: 5))
            pause(0.8)
            if let snapPrefix {
                snap("\(snapPrefix)_0\(page + 4)_onboarding_\(page + 1)")
            }
            next.tap()
        }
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
