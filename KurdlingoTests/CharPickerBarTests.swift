import XCTest

/// UI Tests for CharPickerBar — verifies each special Kurdish character
/// is inserted into the active text field when tapped.
final class CharPickerBarTests: XCTestCase {

    var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launchArguments = ["--uitesting", "--skip-auth"]
        app.launch()
    }

    override func tearDownWithError() throws {
        app = nil
    }

    // MARK: - Navigate to Auth Screen

    private func navigateToAuthScreen() {
        // The app boots to AuthView when not authenticated (--skip-auth flag preserves this)
        // Wait for the email field to appear
        let emailField = app.textFields["E-name"]
        XCTAssertTrue(emailField.waitForExistence(timeout: 5), "Email text field not found")
        emailField.tap()
    }

    // MARK: - Tests

    func testCharPickerBar_Exists() throws {
        navigateToAuthScreen()
        // The keyboard toolbar should be visible
        let toolbar = app.toolbars.firstMatch
        XCTAssertTrue(toolbar.waitForExistence(timeout: 3), "Keyboard toolbar not visible")
    }

    func testCharPickerBar_InsertE_WithCircumflex() throws {
        navigateToAuthScreen()
        let emailField = app.textFields["E-name"]
        emailField.tap()

        let eButton = app.buttons["\u{00EA}"]  // ê
        XCTAssertTrue(eButton.waitForExistence(timeout: 3), "ê button not found in CharPickerBar")
        eButton.tap()

        let value = emailField.value as? String ?? ""
        XCTAssertTrue(value.contains("\u{00EA}"), "Expected ê in field, got: \(value)")
    }

    func testCharPickerBar_InsertI_WithCircumflex() throws {
        navigateToAuthScreen()
        let emailField = app.textFields["E-name"]
        emailField.tap()

        let iButton = app.buttons["\u{00EE}"]  // î
        XCTAssertTrue(iButton.waitForExistence(timeout: 3), "î button not found in CharPickerBar")
        iButton.tap()

        let value = emailField.value as? String ?? ""
        XCTAssertTrue(value.contains("\u{00EE}"), "Expected î in field, got: \(value)")
    }

    func testCharPickerBar_InsertU_WithCircumflex() throws {
        navigateToAuthScreen()
        let emailField = app.textFields["E-name"]
        emailField.tap()

        let uButton = app.buttons["\u{00FB}"]  // û
        XCTAssertTrue(uButton.waitForExistence(timeout: 3), "û button not found in CharPickerBar")
        uButton.tap()

        let value = emailField.value as? String ?? ""
        XCTAssertTrue(value.contains("\u{00FB}"), "Expected û in field, got: \(value)")
    }

    func testCharPickerBar_InsertC_WithCedilla() throws {
        navigateToAuthScreen()
        let emailField = app.textFields["E-name"]
        emailField.tap()

        let cButton = app.buttons["\u{00E7}"]  // ç
        XCTAssertTrue(cButton.waitForExistence(timeout: 3), "ç button not found in CharPickerBar")
        cButton.tap()

        let value = emailField.value as? String ?? ""
        XCTAssertTrue(value.contains("\u{00E7}"), "Expected ç in field, got: \(value)")
    }

    func testCharPickerBar_InsertS_WithCedilla() throws {
        navigateToAuthScreen()
        let emailField = app.textFields["E-name"]
        emailField.tap()

        let sButton = app.buttons["\u{015F}"]  // ş
        XCTAssertTrue(sButton.waitForExistence(timeout: 3), "ş button not found in CharPickerBar")
        sButton.tap()

        let value = emailField.value as? String ?? ""
        XCTAssertTrue(value.contains("\u{015F}"), "Expected ş in field, got: \(value)")
    }

    func testCharPickerBar_AllFiveChars_InOrder() throws {
        navigateToAuthScreen()
        let emailField = app.textFields["E-name"]
        emailField.tap()

        let chars = ["\u{00EA}", "\u{00EE}", "\u{00FB}", "\u{00E7}", "\u{015F}"]

        for char in chars {
            let button = app.buttons[char]
            XCTAssertTrue(button.waitForExistence(timeout: 3), "\(char) button not found")
            button.tap()
        }

        let value = emailField.value as? String ?? ""
        for char in chars {
            XCTAssertTrue(value.contains(char), "Expected \(char) in field after tapping all chars. Value: \(value)")
        }
    }
}
