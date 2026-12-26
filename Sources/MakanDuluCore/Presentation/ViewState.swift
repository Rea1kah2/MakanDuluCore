import Foundation

public enum ViewState<Value: Equatable>: Equatable {
    case idle
    case loading
    case loaded(Value)
    case empty
    case error(String)

    public var isLoading: Bool {
        if case .loading = self {
            return true
        }
        return false
    }

    public var value: Value? {
        if case .loaded(let payload) = self {
            return payload
        }
        return nil
    }
}
