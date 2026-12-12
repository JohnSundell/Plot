/**
*  Plot
*  Copyright (c) John Sundell 2019
*  MIT license, see LICENSE file for details
*/

import XCTest
@testable import Plot

final class SiteMapDateTests: XCTestCase {
    // A sitemap's `<lastmod>` must be a W3C Datetime (Gregorian ISO 8601).
    // The shared date formatter therefore has to use a fixed locale, just
    // like the RSS formatter does. Without it, the formatter follows the
    // current locale's calendar, so e.g. a device set to a Thai (Buddhist)
    // or Japanese calendar would render "2562-10-17"/"0001-10-17" instead
    // of "2019-10-17".
    func testDateFormatterUsesFixedPOSIXLocale() {
        XCTAssertEqual(
            SiteMap.dateFormatter.locale,
            Locale(identifier: "en_US_POSIX")
        )
    }
}
