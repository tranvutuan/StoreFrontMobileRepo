//
//  ProductStoreTests.swift
//  StoreFrontMobile
//
//  Created by Tony Tran on 2026-02-06.
//
import Testing
import Foundation
@testable import StoreFrontAppClip


@MainActor
struct ProductStoreTest {
    let network: NetworkMock
    let store: ProductStore
    
    init() {
        network = NetworkMock()
        store = ProductStore(service: network)
    }
    
    @Test func testStoreSendOnAppear() async {
        network.handler = {
            let result: [ProductDTO] = try Helper.loadMyData(filename: "products")
            return result
        }
        
        store.send(.onAppear)
        await store.fetchTask?.value
        
        #expect(store.state.products.count == 4)
    }
    
    @Test func testStoreSendOnTap() {
        let product = Product(
            id: "1",
            title: "Hoodie",
            description: "unisex-hoodie",
            descriptionHTML: "",
            isAvailableForSale: true,
            handle: "unisex-hoodie",
            productType: "hoodie",
            tags: ["DTG", "Hoodies"],
            vendor: "prinity",
            priceRange: PriceRange(
                min: Money(amount: 9.0, currencyCode: "CAD"),
                max: Money(amount: 90.0, currencyCode: "CAD")
            ),
            compareAtPriceRange: PriceRange(
                min: Money(amount: 9.0, currencyCode: "CAD"),
                max: Money(amount: 90.0, currencyCode: "CAD")
            ),
            images: [],
            options: [],
            requiresSellingPlan: false,
            onlineStoreURL: nil,
            media: [],
            variants: [],
            collections: []
        )

        store.send(.onTap(product))

        #expect(store.state.screen == .productDetails(handle: "unisex-hoodie"))
    }
    
    @Test func testTotalAmount_1() {
        let product = Product(
            id: "1",
            title: "Hoodie",
            description: "unisex-hoodie",
            descriptionHTML: "",
            isAvailableForSale: true,
            handle: "unisex-hoodie",
            productType: "hoodie",
            tags: ["DTG", "Hoodies"],
            vendor: "prinity",
            priceRange: PriceRange(
                min: Money(amount: 9.0, currencyCode: "CAD"),
                max: Money(amount: 90.0, currencyCode: "CAD")
            ),
            compareAtPriceRange: PriceRange(
                min: Money(amount: 9.0, currencyCode: "CAD"),
                max: Money(amount: 90.0, currencyCode: "CAD")
            ),
            images: [],
            options: [],
            requiresSellingPlan: false,
            onlineStoreURL: nil,
            media: [],
            variants: [],
            collections: []
        )
        
        let variant1 = ProductVariant(
            id: "variant-1",
            title: "Default variant",
            quantityAvailable: 10,
            isAvailableForSale: true,
            currentlyNotInStock: false,
            price: Money(amount: 49.0, currencyCode: "CAD"),
            compareAtPrice: Money(amount: 59.0, currencyCode: "CAD"),
            sku: "SKU-1",
            selectedOptions: [
                SelectedOption(name: "Size", value: "M"),
                SelectedOption(name: "Color", value: "Black")
            ],
            image: ProductImage(
                id: "image-1",
                url: URL(string: "https://example.com/image.png")
            ),
            productId: "1",
            productHandle: "unisex-hoodie"
        )
        
        let variant2 = ProductVariant(
            id: "variant-2",
            title: "Default variant",
            quantityAvailable: 10,
            isAvailableForSale: true,
            currentlyNotInStock: false,
            price: Money(amount: 59.0, currencyCode: "CAD"),
            compareAtPrice: Money(amount: 69.0, currencyCode: "CAD"),
            sku: "SKU-2",
            selectedOptions: [
                SelectedOption(name: "Size", value: "M"),
                SelectedOption(name: "Color", value: "Black")
            ],
            image: ProductImage(
                id: "image-1",
                url: URL(string: "https://example.com/image.png")
            ),
            productId: "1",
            productHandle: "unisex-hoodie"
        )
        
        let variant3 = ProductVariant(
            id: "variant-3",
            title: "Default variant",
            quantityAvailable: 10,
            isAvailableForSale: true,
            currentlyNotInStock: false,
            price: Money(amount: 69.0, currencyCode: "CAD"),
            compareAtPrice: Money(amount: 69.0, currencyCode: "CAD"),
            sku: "SKU-2",
            selectedOptions: [
                SelectedOption(name: "Size", value: "M"),
                SelectedOption(name: "Color", value: "Black")
            ],
            image: ProductImage(
                id: "image-1",
                url: URL(string: "https://example.com/image.png")
            ),
            productId: "1",
            productHandle: "unisex-hoodie"
        )

        // Add variant1 + variant2 + 2*variant3
        store.send(.addToCart(product, variant1))
        store.send(.addToCart(product, variant2))
        store.send(.addToCart(product, variant3))
        store.send(.addToCart(product, variant3))
        
        #expect(store.state.cartItems.count == 4)
        #expect(store.state.totalAmount == 246)
        
        // Add variant1 + variant2 + variant3
        store.send(.removeItem(product, variant3))
        
        #expect(store.state.cartItems.count == 3)
        #expect(store.state.totalAmount == 177)
    }
    
    @Test func testTotalAmount_2() {
        let product1 = Product(
            id: "1",
            title: "Hoodie",
            description: "unisex-hoodie-1",
            descriptionHTML: "",
            isAvailableForSale: true,
            handle: "unisex-hoodie",
            productType: "hoodie",
            tags: ["DTG", "Hoodies"],
            vendor: "prinity",
            priceRange: PriceRange(
                min: Money(amount: 9.0, currencyCode: "CAD"),
                max: Money(amount: 90.0, currencyCode: "CAD")
            ),
            compareAtPriceRange: PriceRange(
                min: Money(amount: 9.0, currencyCode: "CAD"),
                max: Money(amount: 90.0, currencyCode: "CAD")
            ),
            images: [],
            options: [],
            requiresSellingPlan: false,
            onlineStoreURL: nil,
            media: [],
            variants: [],
            collections: []
        )
        
        let product2 = Product(
            id: "2",
            title: "Hoodie",
            description: "unisex-hoodie-2",
            descriptionHTML: "",
            isAvailableForSale: true,
            handle: "unisex-hoodie",
            productType: "hoodie",
            tags: ["DTG", "Hoodies"],
            vendor: "prinity",
            priceRange: PriceRange(
                min: Money(amount: 9.0, currencyCode: "CAD"),
                max: Money(amount: 90.0, currencyCode: "CAD")
            ),
            compareAtPriceRange: PriceRange(
                min: Money(amount: 9.0, currencyCode: "CAD"),
                max: Money(amount: 90.0, currencyCode: "CAD")
            ),
            images: [],
            options: [],
            requiresSellingPlan: false,
            onlineStoreURL: nil,
            media: [],
            variants: [],
            collections: []
        )
        
        let variant1_1 = ProductVariant(
            id: "variant-1-1",
            title: "Default variant",
            quantityAvailable: 10,
            isAvailableForSale: true,
            currentlyNotInStock: false,
            price: Money(amount: 10.0, currencyCode: "CAD"),
            compareAtPrice: Money(amount: 59.0, currencyCode: "CAD"),
            sku: "SKU-1",
            selectedOptions: [
                SelectedOption(name: "Size", value: "M"),
                SelectedOption(name: "Color", value: "Black")
            ],
            image: ProductImage(
                id: "image-1",
                url: URL(string: "https://example.com/image.png")
            ),
            productId: "1",
            productHandle: "unisex-hoodie"
        )
        
        let variant1_2 = ProductVariant(
            id: "variant-1-2",
            title: "Default variant",
            quantityAvailable: 10,
            isAvailableForSale: true,
            currentlyNotInStock: false,
            price: Money(amount: 20.0, currencyCode: "CAD"),
            compareAtPrice: Money(amount: 69.0, currencyCode: "CAD"),
            sku: "SKU-2",
            selectedOptions: [
                SelectedOption(name: "Size", value: "M"),
                SelectedOption(name: "Color", value: "Black")
            ],
            image: ProductImage(
                id: "image-1",
                url: URL(string: "https://example.com/image.png")
            ),
            productId: "1",
            productHandle: "unisex-hoodie"
        )
        
        let variant2_1 = ProductVariant(
            id: "variant-2-1",
            title: "Default variant",
            quantityAvailable: 10,
            isAvailableForSale: true,
            currentlyNotInStock: false,
            price: Money(amount: 30.0, currencyCode: "CAD"),
            compareAtPrice: Money(amount: 69.0, currencyCode: "CAD"),
            sku: "SKU-2",
            selectedOptions: [
                SelectedOption(name: "Size", value: "M"),
                SelectedOption(name: "Color", value: "Black")
            ],
            image: ProductImage(
                id: "image-1",
                url: URL(string: "https://example.com/image.png")
            ),
            productId: "1",
            productHandle: "unisex-hoodie"
        )

        // Add variant1_1 + variant1_2 + variant2_1
        store.send(.addToCart(product1, variant1_1))
        store.send(.addToCart(product1, variant1_2))
        store.send(.addToCart(product2, variant2_1))
        
        #expect(store.state.cartItems.count == 3)
        #expect(store.state.totalAmount == 60)
        
        // Remove variant2_1
        store.send(.removeItem(product2, variant2_1))

        #expect(store.state.cartItems.count == 2)
        #expect(store.state.totalAmount == 30)
    }
    
    @Test func testGroupedCartItems() {
        let product1 = Product(
            id: "1",
            title: "Hoodie",
            description: "unisex-hoodie-1",
            descriptionHTML: "",
            isAvailableForSale: true,
            handle: "unisex-hoodie",
            productType: "hoodie",
            tags: ["DTG", "Hoodies"],
            vendor: "prinity",
            priceRange: PriceRange(
                min: Money(amount: 9.0, currencyCode: "CAD"),
                max: Money(amount: 90.0, currencyCode: "CAD")
            ),
            compareAtPriceRange: PriceRange(
                min: Money(amount: 9.0, currencyCode: "CAD"),
                max: Money(amount: 90.0, currencyCode: "CAD")
            ),
            images: [],
            options: [],
            requiresSellingPlan: false,
            onlineStoreURL: nil,
            media: [],
            variants: [],
            collections: []
        )
        
        let variant1 = ProductVariant(
            id: "variant-1",
            title: "Default variant",
            quantityAvailable: 10,
            isAvailableForSale: true,
            currentlyNotInStock: false,
            price: Money(amount: 10.0, currencyCode: "CAD"),
            compareAtPrice: Money(amount: 59.0, currencyCode: "CAD"),
            sku: "SKU-1",
            selectedOptions: [
                SelectedOption(name: "Size", value: "M"),
                SelectedOption(name: "Color", value: "Black")
            ],
            image: ProductImage(
                id: "image-1",
                url: URL(string: "https://example.com/image.png")
            ),
            productId: "1",
            productHandle: "unisex-hoodie"
        )
        
        let variant2 = ProductVariant(
            id: "variant-2",
            title: "Default variant",
            quantityAvailable: 10,
            isAvailableForSale: true,
            currentlyNotInStock: false,
            price: Money(amount: 59.0, currencyCode: "CAD"),
            compareAtPrice: Money(amount: 69.0, currencyCode: "CAD"),
            sku: "SKU-2",
            selectedOptions: [
                SelectedOption(name: "Size", value: "M"),
                SelectedOption(name: "Color", value: "Black")
            ],
            image: ProductImage(
                id: "image-1",
                url: URL(string: "https://example.com/image.png")
            ),
            productId: "1",
            productHandle: "unisex-hoodie"
        )
        
        store.send(.addToCart(product1, variant1))
        store.send(.addToCart(product1, variant1))
        
        store.send(.addToCart(product1, variant2))
        
        let groupsItem = store.state.groupedCartItems
        
        let variant1Items = groupsItem.filter {
            $0.variant.id == variant1.id
        }.first
        
        let variant2Items = groupsItem.filter {
            $0.variant.id == variant2.id
        }.first
        
        #expect(variant1Items?.quantity == 2)
        #expect(variant2Items?.quantity == 1)
    }
}
