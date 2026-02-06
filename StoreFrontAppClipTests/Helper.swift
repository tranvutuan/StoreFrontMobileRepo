//
//  Helper.swift
//  StoreFrontMobile
//
//  Created by Tony Tran on 2026-02-06.
//

import Foundation

class Helper {
    static func loadMyData<T: Decodable> (filename: String) throws -> T {
        guard let filePath = Bundle(for: Helper.self).url(forResource: filename, withExtension: "json") else {
            throw URLError(.badURL)
        }

        guard let data = try? Data(contentsOf: filePath) else {
            throw URLError(.badURL)
        }

        do {
            let decodedData = try JSONDecoder().decode(T.self, from: data)
            return decodedData
        } catch {
            throw URLError(.cannotDecodeRawData)
        }
    }
}
