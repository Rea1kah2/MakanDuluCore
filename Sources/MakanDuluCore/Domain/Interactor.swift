import Combine
import Foundation

public struct Interactor<Request, Response, Repo: Repository>: UseCase
    where Repo.Request == Request, Repo.Response == Response {

    private let repository: Repo

    public init(repository: Repo) {
        self.repository = repository
    }

    public func execute(request: Request?) -> AnyPublisher<Response, Error> {
        repository.execute(request: request)
    }
}

public struct AnyUseCase<Request, Response>: UseCase {
    private let executeHandler: (Request?) -> AnyPublisher<Response, Error>

    public init<U: UseCase>(_ useCase: U) where U.Request == Request, U.Response == Response {
        self.executeHandler = useCase.execute(request:)
    }

    public init(execute: @escaping (Request?) -> AnyPublisher<Response, Error>) {
        self.executeHandler = execute
    }

    public func execute(request: Request?) -> AnyPublisher<Response, Error> {
        executeHandler(request)
    }
}
