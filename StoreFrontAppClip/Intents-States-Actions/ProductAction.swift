//
//  ProductAction.swift
//  StoreFrontMobile
//
//  Created by Tony Tran on 2026-02-06.
//

enum ProductAction {
    case setProducts([Product])
    case setErrorMessage(String)
    case setScreen(ScreenName)
    case addToCart(Product, ProductVariant)
    case removeItem(Product, ProductVariant)
    case removeAllItems(Product, ProductVariant)
    case setLoading(Bool)
}
