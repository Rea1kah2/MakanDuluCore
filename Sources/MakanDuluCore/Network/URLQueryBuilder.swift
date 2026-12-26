import Foundation

public enum URLQueryBuilder {
    private static let strictQueryAllowed: CharacterSet = {
        CharacterSet.alphanumerics.union(CharacterSet(charactersIn: "-._~"))
    }()

    public static func buildURL(
        baseURL: String,
        path: String,
        queryItems: [URLQueryItem] = []
    ) -> URL? {
        let normalizedBase = baseURL.hasSuffix("/") ? String(baseURL.dropLast()) : baseURL
        let normalizedPath = path.hasPrefix("/") ? path : "/\(path)"

        guard var components = URLComponents(string: "\(normalizedBase)\(normalizedPath)"),
              let scheme = components.scheme,
              let host = components.host,
              !scheme.isEmpty,
              !host.isEmpty else {
            return nil
        }

        if !queryItems.isEmpty {
            let encodedPairs = queryItems.compactMap { item -> String? in
                guard let encodedName = encodeQueryComponent(item.name) else {
                    return nil
                }
                guard let rawValue = item.value else {
                    return encodedName
                }
                guard let encodedValue = encodeQueryComponent(rawValue) else {
                    return nil
                }
                return "\(encodedName)=\(encodedValue)"
            }
            components.percentEncodedQuery = encodedPairs.joined(separator: "&")
        }

        return components.url
    }

    public static func encodeQueryComponent(_ value: String) -> String? {
        value.addingPercentEncoding(withAllowedCharacters: strictQueryAllowed)
    }
}
