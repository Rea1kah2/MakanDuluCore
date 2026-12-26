import Foundation

public enum AppError: LocalizedError, Equatable {
    case networkUnavailable
    case invalidURL
    case decodingFailed
    case serverError(String)
    case emptyInput(String)
    case databaseError(String)
    case unknown(String)

    public var localizationKey: String {
        switch self {
        case .networkUnavailable:
            return "error.network_unavailable"
        case .invalidURL:
            return "error.invalid_url"
        case .decodingFailed:
            return "error.decoding_failed"
        case .serverError:
            return "error.server"
        case .emptyInput:
            return "error.empty_input"
        case .databaseError:
            return "error.database"
        case .unknown:
            return "error.unknown"
        }
    }

    public var errorDescription: String? {
        switch self {
        case .networkUnavailable:
            return "Koneksi internet sedang bermasalah. Periksa jaringanmu lalu coba lagi."
        case .invalidURL:
            return "Alamat layanan tidak valid."
        case .decodingFailed:
            return "Format data dari server belum dapat diproses."
        case .serverError(let message):
            return message.isEmpty ? "Terjadi gangguan pada server." : message
        case .emptyInput(let message):
            return message
        case .databaseError(let message):
            return message.isEmpty ? "Gagal menyimpan data lokal." : message
        case .unknown(let message):
            return message.isEmpty ? "Terjadi kesalahan yang tidak terduga." : message
        }
    }
}
