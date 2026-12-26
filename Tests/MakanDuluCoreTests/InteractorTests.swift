import Combine
@testable import MakanDuluCore
import XCTest

private struct MockRepository: Repository {
    typealias Request = String
    typealias Response = Int

    let handler: (String?) -> AnyPublisher<Int, Error>

    func execute(request: String?) -> AnyPublisher<Int, Error> {
        handler(request)
    }
}

final class InteractorTests: XCTestCase {
    private var cancellables: Set<AnyCancellable> = []

    override func tearDown() {
        cancellables.removeAll()
        super.tearDown()
    }

    func testInteractorForwardsRequestAndEmitsResponse() {
        var capturedRequest: String?
        let repo = MockRepository { request in
            capturedRequest = request
            return Just(request?.count ?? 0)
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }
        let sut = Interactor(repository: repo)

        let expectation = expectation(description: "Value emitted")
        var output: Int?

        sut.execute(request: "MakanDulu")
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected failure: \(error)")
                    }
                },
                receiveValue: { value in
                    output = value
                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1.0)
        XCTAssertEqual(capturedRequest, "MakanDulu")
        XCTAssertEqual(output, 9)
    }

    func testAnyUseCasePropagatesErrorsAndErasesType() {
        let failingRepo = MockRepository { _ in
            Fail(error: AppError.networkUnavailable).eraseToAnyPublisher()
        }
        let erased = AnyUseCase(Interactor(repository: failingRepo))

        let expectation = expectation(description: "Error propagated")
        var receivedError: Error?

        erased.execute(request: "test")
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        receivedError = error
                        expectation.fulfill()
                    }
                },
                receiveValue: { _ in
                    XCTFail("Should not emit value")
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1.0)
        XCTAssertEqual(receivedError as? AppError, .networkUnavailable)
    }
}
