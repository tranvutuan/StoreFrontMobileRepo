//
//  NetworkMock.swift
//  StoreFrontMobile
//
//  Created by Tony Tran on 2026-02-06.
//

import Testing
import Foundation
@testable import StoreFrontAppClip

enum NetworkMockError: Error {
    case missingRequestHandler
}

final class NetworkMock: NetworkProtocol {
    var handler: (() async throws -> Any)?
    
    init() {}
    
    func fetch<T: NetworkRequest>(request: T, keyDecodingStrategy: JSONDecoder.KeyDecodingStrategy = .useDefaultKeys) async throws -> T.Response {
        guard let handler = handler else {
            throw NetworkMockError.missingRequestHandler
        }
        
        return try await handler() as! T.Response
    }
}
