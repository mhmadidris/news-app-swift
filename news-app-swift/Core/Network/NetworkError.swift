//
//  NetworkError.swift
//  news-app-swift
//
//  Created by Idris on 02/12/26.
//

import Foundation

enum NetworkError: LocalizedError, Equatable {
    case invalidURL
    case noInternet
    case unauthorized
    case rateLimited
    case maximumResultsReached
    case decoding
    case server(String)

    init(statusCode: Int, apiCode: String?, message: String?) {
        switch apiCode {
        case "apiKeyMissing", "apiKeyInvalid", "apiKeyDisabled", "apiKeyExhausted":
            self = .unauthorized
        case "rateLimited":
            self = .rateLimited
        case "maximumResultsReached":
            self = .maximumResultsReached
        default:
            switch statusCode {
            case 401: self = .unauthorized
            case 429: self = .rateLimited
            default:  self = .server(message ?? "Server error (\(statusCode))")
            }
        }
    }

    var errorDescription: String? {
        switch self {
        case .invalidURL:            "URL tidak valid."
        case .noInternet:            "Tidak ada koneksi internet. Periksa jaringan kamu."
        case .unauthorized:          "API key tidak valid atau belum diisi."
        case .rateLimited:           "Terlalu banyak permintaan. Coba lagi nanti."
        case .maximumResultsReached: "Semua hasil sudah ditampilkan."
        case .decoding:              "Gagal membaca data dari server."
        case .server(let message):   message
        }
    }
}

/// Bentuk body error dari NewsAPI: {"status":"error","code":"apiKeyInvalid","message":"..."}
struct APIErrorResponse: Decodable {
    let status: String
    let code: String?
    let message: String?
}
