@testable import MakanDuluCore
import XCTest

final class URLQueryBuilderTests: XCTestCase {
    func testBuildURLEncodesAmpersandInSearchQuery() throws {
        let url = try XCTUnwrap(
            URLQueryBuilder.buildURL(
                baseURL: "https://restaurant-api.dicoding.dev",
                path: "/search",
                queryItems: [URLQueryItem(name: "q", value: "Mie & Kopi")]
            )
        )

        XCTAssertEqual(
            url.absoluteString,
            "https://restaurant-api.dicoding.dev/search?q=Mie%20%26%20Kopi"
        )
    }

    func testBuildURLEncodesReservedCharactersProperly() throws {
        let url = try XCTUnwrap(
            URLQueryBuilder.buildURL(
                baseURL: "https://restaurant-api.dicoding.dev/",
                path: "search",
                queryItems: [
                    URLQueryItem(name: "q", value: "a=1&b=2+3#top?x")
                ]
            )
        )

        XCTAssertEqual(
            url.absoluteString,
            "https://restaurant-api.dicoding.dev/search?q=a%3D1%26b%3D2%2B3%23top%3Fx"
        )
    }

    func testBuildURLJoinsMultipleQueryItems() throws {
        let url = try XCTUnwrap(
            URLQueryBuilder.buildURL(
                baseURL: "https://example.com",
                path: "/items",
                queryItems: [
                    URLQueryItem(name: "city", value: "Medan"),
                    URLQueryItem(name: "q", value: "Soto & Teh")
                ]
            )
        )

        XCTAssertEqual(
            url.absoluteString,
            "https://example.com/items?city=Medan&q=Soto%20%26%20Teh"
        )
    }

    func testBuildURLWithoutQueryItemsHasNoTrailingQuestionMark() throws {
        let url = try XCTUnwrap(
            URLQueryBuilder.buildURL(
                baseURL: "https://restaurant-api.dicoding.dev",
                path: "/list"
            )
        )

        XCTAssertEqual(url.absoluteString, "https://restaurant-api.dicoding.dev/list")
    }

    func testBuildURLReturnsNilForInvalidBaseURL() {
        let url = URLQueryBuilder.buildURL(
            baseURL: "not-a-valid-url",
            path: "/list"
        )
        XCTAssertNil(url)
    }
}
