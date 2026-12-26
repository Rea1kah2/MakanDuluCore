@testable import MakanDuluCore
import XCTest

final class AppErrorAndViewStateTests: XCTestCase {
    func testAppErrorLocalizationKeysAndDescriptions() {
        XCTAssertEqual(AppError.networkUnavailable.localizationKey, "error.network_unavailable")
        XCTAssertEqual(AppError.invalidURL.localizationKey, "error.invalid_url")
        XCTAssertEqual(AppError.decodingFailed.localizationKey, "error.decoding_failed")
        XCTAssertEqual(AppError.serverError("").localizationKey, "error.server")
        XCTAssertEqual(AppError.emptyInput("Kosong").errorDescription, "Kosong")
        XCTAssertEqual(AppError.databaseError("").localizationKey, "error.database")
        XCTAssertEqual(AppError.unknown("").localizationKey, "error.unknown")
        XCTAssertFalse(AppError.networkUnavailable.errorDescription?.isEmpty ?? true)
    }

    func testViewStateHelpers() {
        let idle: ViewState<[String]> = .idle
        let loading: ViewState<[String]> = .loading
        let loaded: ViewState<[String]> = .loaded(["Melting Pot"])
        let empty: ViewState<[String]> = .empty
        let failed: ViewState<[String]> = .error("Oops")

        XCTAssertFalse(idle.isLoading)
        XCTAssertTrue(loading.isLoading)
        XCTAssertEqual(loaded.value, ["Melting Pot"])
        XCTAssertNil(empty.value)
        XCTAssertNil(failed.value)
        XCTAssertEqual(failed, .error("Oops"))
    }
}
