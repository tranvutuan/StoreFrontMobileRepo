//
//  ProductReducer.swift
//  StoreFrontMobile
//
//  Created by Tony Tran on 2026-02-06.
//
import Foundation

enum ProductReducer {
    static func reduce(state: inout ProductState, action: ProductAction) {
        switch action {
            case .setProducts(let products):
                state.products = products
            case .setErrorMessage(let message):
                state.errorMessage = message
            case .setLoading(let isLoading):
                state.isLoading = isLoading
            case .setScreen(let name):
                state.screen = name
            case .addToCart(let product, let variant):
                let item = ProductState.CartItem(
                    id: UUID().uuidString,
                    product: product,
                    variant: variant,
                    quantity: 1
                )
                state.cartItems.append(item)
            case .removeAllItems(let product, let variant):
                state.cartItems.removeAll { item in
                    item.product.id == product.id && item.variant.id == variant.id
                }
            case .removeItem(let product, let variant):
                var isRemoved = false
                
                state.cartItems.removeAll { item in
                    if isRemoved == false && item.product.id == product.id && item.variant.id == variant.id {
                        isRemoved = true
                        
                        return true
                    }
                    
                    return false
                }
        }
    }
}
