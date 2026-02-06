//
//  NetworkService.swift
//  StoreFrontMobile
//
//  Created by Tony Tran on 2026-02-06.
//

import Foundation

enum ProductError: Error {
    case badResponse
    case badDataFormat
}

protocol NetworkProtocol {
    func fetch<T: NetworkRequest>(request: T, keyDecodingStrategy: JSONDecoder.KeyDecodingStrategy) async throws -> T.Response
}

final class NetworkService: NetworkProtocol {
    func fetch<T: NetworkRequest>(request: T, keyDecodingStrategy: JSONDecoder.KeyDecodingStrategy = .useDefaultKeys) async throws -> T.Response {
        do {
            let (data, response) = try await URLSession.shared.data(for: request.url)
            
            guard let httpUrlResponse = response as? HTTPURLResponse, httpUrlResponse.statusCode == 200 else {
                throw ProductError.badResponse
            }
            
            let decoder: JSONDecoder = JSONDecoder()
            decoder.keyDecodingStrategy = keyDecodingStrategy
            
            do {
                let result = try decoder.decode(T.Response.self, from: data)
                return result
            } catch {
                throw ProductError.badDataFormat
            }
        } catch let error {
            if error is CancellationError {
                throw CancellationError()
            } else if let e = error as? URLError, e.code == .cancelled {
                throw CancellationError()
            } else {
                throw error
            }
        }
    }
}
