//
//  ProductStore.swift
//  StoreFrontMobile
//
//  Created by Tony Tran on 2026-02-06.
//

import Foundation

@MainActor
@Observable final class ProductStore {
    var state: ProductState = ProductState()
    private(set) var route: ProductRoute = .none
    
    private(set) var networkService: NetworkProtocol
    private(set) var fetchTask: Task<Void, Never>?
    
    init<T: NetworkProtocol>(service: T = NetworkService()) {
        networkService = service
    }
    
    func send(_ intent: ProductIntent) {
        switch intent {
            case .onAppear:
                fetchAllProducts()
            case .onTap(let product):
                onTap(product: product)
            case .addToCart(let product, let variant):
                addToCart(product: product, variant: variant)
            case .removeItem(let product, let variant):
                removeItem(product: product, variant: variant, quantityRemoved: 1)
            case .viewCart:
                viewCart()
            case .removeAllItems(let product, let variant):
                removeAllItems(product: product, variant: variant)
            case .didRoute:
                route = .none
            case .dismissError:
                dispatch(action: .setErrorMessage(""))
        }
    }
    
    func fetchAllProducts() {
        dispatch(action: .setLoading(true))
        fetchTask?.cancel()
        
        fetchTask = Task {
            do {
                let response: [ProductDTO] = try await networkService.fetch(request: ProductNetworkRequest(), keyDecodingStrategy: .useDefaultKeys)
                guard Task.isCancelled == false else { return }
                
                let products = response.map(Product.init(dto:))
                dispatch(action: .setProducts(products))
                
            } catch is CancellationError {
                return
            } catch let error {
                dispatch(action: .setErrorMessage(error.localizedDescription))
            }
            
            dispatch(action: .setLoading(false))
        }
    }
}


private extension ProductStore {
    func dispatch(action: ProductAction) {
        ProductReducer.reduce(state: &state, action: action)
    }
    
    func onTap(product: Product) {
        dispatch(action: .setScreen(.productDetails(handle: product.handle)))
        
        route = .showProductDetails(handle: product.handle)
    }
    
    func addToCart(product: Product, variant: ProductVariant) {
        dispatch(action: .addToCart(product, variant))
    }
    
    func removeItem(product: Product, variant: ProductVariant, quantityRemoved: Int) {
        dispatch(action: .removeItem(product, variant))
    }
    
    func removeAllItems(product: Product, variant: ProductVariant) {
        dispatch(action: .removeAllItems(product, variant))
    }
    
    func viewCart() {
        dispatch(action: .setScreen(.cartView))
        route = .showCart
    }
}
