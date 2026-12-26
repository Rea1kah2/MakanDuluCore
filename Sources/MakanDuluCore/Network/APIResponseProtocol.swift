import Foundation

public protocol APIResponseProtocol {
    var error: Bool? { get }
    var message: String? { get }
}
