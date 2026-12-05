//
//  AppCopyrightTests.swift
//  LainTSXAppTests
//

import XCTest
@testable import LainTSXApp

final class AppCopyrightTests: XCTestCase {
    func testNotice() {
        XCTAssertEqual(AppCopyright.notice, "© 2024 Takumi Muraishi")
    }

    /// 表示の年と名義が `LICENSE` の 1 行目と食い違わないことを確かめる。
    func testNoticeMatchesLicense() throws {
        let licenseURL = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appendingPathComponent("LICENSE")
        let license = try String(contentsOf: licenseURL, encoding: .utf8)
        let firstLine = try XCTUnwrap(license.split(separator: "\n").first)

        let holder = AppCopyright.notice.replacingOccurrences(of: "© ", with: "")
        XCTAssertTrue(
            firstLine.contains("Copyright (c) \(holder)."),
            "LICENSE の 1 行目（\(firstLine)）と \(AppCopyright.notice) の年・名義が違います"
        )
    }

    func testAccessibilityIdentifiers() {
        XCTAssertEqual(AppCopyright.noticeIdentifier, "about_copyright")
        XCTAssertEqual(AppCopyright.descriptionIdentifier, "about_copyright_description")
    }
}
