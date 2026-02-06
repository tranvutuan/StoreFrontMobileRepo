//
//  ProductState.swift
//  StoreFrontMobile
//
//  Created by Tony Tran on 2026-02-06.
//

import Foundation

struct CartItem {
    let id: String
    let product: Product
    let variant: ProductVariant
    let quantity: Int
}

struct ProductState {
    var products: [Product] = [Product]()
    var cartItems: [ProductState.CartItem] = [CartItem]()
    var errorMessage: String = ""
    var screen: ScreenName = .productList
    var isLoading: Bool = false
}

extension ProductState {
    struct CartItem: Identifiable, Equatable {
        let id: String
        let product: Product
        let variant: ProductVariant
        let quantity: Int
    }

    var groupedCartItems: [CartItem] {
        let groups = Dictionary(grouping: cartItems, by: { $0.product.id + "-" + $0.variant.id })
        return groups.compactMap { key, items in
            guard let first = items.first else { return nil }
            return CartItem(id: key, product: first.product, variant: first.variant, quantity: items.count)
        }
        .sorted { $0.id < $1.id }
    }
    
    var totalAmount: Decimal {
        groupedCartItems.reduce(Decimal.zero) { partial, line in
            partial + unitPrice(for: line.product, variant: line.variant) * Decimal(line.quantity)
        }
    }
    
    func unitPrice(for product: Product, variant: ProductVariant) -> Decimal {
        return variant.price.amount
    }
}
