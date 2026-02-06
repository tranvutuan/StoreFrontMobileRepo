//
//  ProductIntent.swift
//  StoreFrontMobile
//
//  Created by Tony Tran on 2026-02-06.
//

enum ProductIntent {
    case onAppear
    case onTap(Product)
    case addToCart(Product, ProductVariant)
    case removeAllItems(Product, ProductVariant)
    case removeItem(Product, ProductVariant)
    case viewCart
    case didRoute
    case dismissError
}
