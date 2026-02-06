//
//  URLParser.swift
//  StoreFrontMobile
//
//  Created by Tony Tran on 2026-02-06.
//

import Foundation

struct URLParser {
    func process(url: URL) -> ScreenName {
        guard url.host == "shop.reactivapp.com" else {
            return .invalid(reason: .unknownHost)
        }
        
        let parts = url.pathComponents.filter { $0 != "/" }
        
        guard parts.count == 2 else {
            return .invalid(reason: .invalidURL)
        }
        
        if parts == ["collections", "all"] {
            return .productList
        } else {
            if parts.first == "product", let productHandle = parts.last, productHandle.isEmpty == false  {
                return .productDetails(handle: productHandle)
            } else {
                return .invalid(reason: .invalidURL)
            }
        }
    }
}
