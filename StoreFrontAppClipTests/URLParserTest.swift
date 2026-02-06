//
//  URLParserTest.swift
//  StoreFrontMobile
//
//  Created by Tony Tran on 2026-02-06.
//

import Testing
import Foundation
@testable import StoreFrontAppClip


struct URLParserTests {
    var parser: URLParser = URLParser()
    
    @Test func testParser_1() {
        let screenName = parser.process(
            url: URL.init(
                string: "https://shop.reactivapp.com/collections/all"
            )!
        )
        
        #expect(screenName == .productList)
    }
    
    @Test func testParser2() {
        let screenName = parser.process(
            url: URL.init(
                string: "https://shop.reactivapp.com/product/beanie"
            )!
        )
        
        #expect(screenName == .productDetails(handle: "beanie"))
    }
    
    @Test func testParser3() {
        let screenName = parser.process(
            url: URL.init(
                string: "https://shop.reactivapp.ca/product/beanie"
            )!
        )
        
        #expect(screenName == .invalid(reason: .unknownHost))
    }
    
    @Test func testParser4() {
        let screenName = parser.process(
            url: URL.init(
                string: "https://shop.reactivapp.com/all/collections"
            )!
        )
        
        #expect(screenName == .invalid(reason: .invalidURL))
    }
    
    @Test func testParser5() {
        let screenName = parser.process(
            url: URL.init(
                string: "https://shop.reactivapp.com/product"
            )!
        )
        
        #expect(screenName == .invalid(reason: .invalidURL))
    }
}
