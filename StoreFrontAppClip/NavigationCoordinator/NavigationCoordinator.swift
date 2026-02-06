//
//  NavigationCoordinator.swift
//  StoreFrontMobile
//
//  Created by Tony Tran on 2026-02-06.
//

import Foundation

enum URLMalformType {
    case unknownHost
    case invalidURL
    
    var message: String {
        if case .unknownHost = self {
            return "Unknown host"
        }
        
        return "Invalid url"
    }
}

enum ScreenName: Hashable {
    case none
    case productList
    case productDetails(handle: String)
    case invalid(reason: URLMalformType)
    case cartView
}

@Observable
final class NavigationCoordinator {
    let parser: URLParser
    var path: [ScreenName] = [ScreenName]()
    
    private(set) var root: ScreenName = .none
    
    init(parser: URLParser = URLParser()) {
        self.parser = parser
    }
}

extension NavigationCoordinator {
    func handleURL(url: URL) {
        let screen = parser.process(url: url)
        
        switch screen {
            case .none:
                set(to: .none)
            case .productList:
                set(to: .productList)
            case .productDetails(let handle):
                set(to: .productDetails(handle: handle))
            case .invalid(let malformType):
                set(to: .invalid(reason: malformType))
            case .cartView:
                set(to: .cartView)
        }
    }
    
    func push(_ page: ScreenName) {
        path.append(page)
    }
}


private extension NavigationCoordinator {
    func set(to screen: ScreenName = .productList) {
        root = screen
        
        path.removeAll()
   }
}
