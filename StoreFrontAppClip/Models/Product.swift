//
//  Product.swift
//  StoreFrontMobile
//
//  Created by Tony Tran on 2026-02-06.
//

import Foundation

struct ProductDTO: Decodable {
    let id: String
    let title: String
    let description: String
    let descriptionHtml: String

    let availableForSale: Bool
    let handle: String
    let productType: String
    let tags: [String]
    let vendor: String

    let priceRange: PriceRangeDTO
    let compareAtPriceRange: PriceRangeDTO

    let images: [ProductImageDTO]
    let options: [ProductOptionDTO]

    let requiresSellingPlan: Bool
    let onlineStoreUrl: String

    let media: [ProductMediaDTO]
    let variants: [ProductVariantDTO]

    let metafields: [String]
    let collections: [String]
}

struct PriceRangeDTO: Decodable {
    let maxVariantPrice: MoneyDTO
    let minVariantPrice: MoneyDTO
}

struct MoneyDTO: Decodable {
    let amount: String
    let currencyCode: String
}

struct ProductImageDTO: Decodable {
    let id: String
    let url: String
}

struct ProductOptionDTO: Decodable {
    let id: String
    let name: String
    let values: [String]
}

struct ProductMediaDTO: Decodable {
    let mediaContentType: String
    let image: MediaImageDTO
}

struct MediaImageDTO: Decodable {
    let url: String
    let id: String
    let altText: String?
    let width: Int
    let height: Int
}

struct ProductVariantDTO: Decodable {
    let id: String
    let title: String
    let quantityAvailable: Int
    let availableForSale: Bool
    let currentlyNotInStock: Bool

    let price: MoneyDTO
    let compareAtPrice: MoneyDTO?

    let sku: String
    let selectedOptions: [SelectedOptionDTO]

    let image: ProductImageDTO
    let product: VariantProductDTO
}

struct SelectedOptionDTO: Decodable {
    let name: String
    let value: String
}

struct VariantProductDTO: Decodable {
    let id: String
    let handle: String
    let options: [ProductOptionDTO]
}


// MARK: - Domain Models (App layer)

struct Product: Identifiable, Equatable {
    let id: String
    let title: String
    let description: String
    let descriptionHTML: String

    let isAvailableForSale: Bool
    let handle: String
    let productType: String
    let tags: [String]
    let vendor: String

    let priceRange: PriceRange
    let compareAtPriceRange: PriceRange

    let images: [ProductImage]
    let options: [ProductOption]

    let requiresSellingPlan: Bool
    let onlineStoreURL: URL?

    let media: [ProductMedia]
    let variants: [ProductVariant]

    let collections: [String]
}

struct PriceRange: Equatable {
    let min: Money
    let max: Money
}

struct Money: Equatable {
    let amount: Decimal
    let currencyCode: String
}

struct ProductImage: Identifiable, Equatable {
    let id: String
    let url: URL?
}

struct ProductOption: Identifiable, Equatable {
    let id: String
    let name: String
    let values: [String]
}

struct ProductMedia: Equatable {
    let contentType: String
    let image: MediaImage
}

struct MediaImage: Equatable {
    let id: String
    let url: URL?
    let altText: String?
    let width: Int
    let height: Int
}

struct ProductVariant: Identifiable, Equatable {
    let id: String
    let title: String
    let quantityAvailable: Int
    let isAvailableForSale: Bool
    let currentlyNotInStock: Bool

    let price: Money
    let compareAtPrice: Money?

    let sku: String
    let selectedOptions: [SelectedOption]

    let image: ProductImage

    let productId: String
    let productHandle: String
}

struct SelectedOption: Equatable {
    let name: String
    let value: String
}


// MARK: - Mapping DTO -> Domain

extension Product {
    init(dto: ProductDTO) {
        id = dto.id
        title = dto.title
        description = dto.description
        descriptionHTML = dto.descriptionHtml

        isAvailableForSale = dto.availableForSale
        handle = dto.handle
        productType = dto.productType
        tags = dto.tags
        vendor = dto.vendor

        priceRange = .init(dto: dto.priceRange)
        compareAtPriceRange = .init(dto: dto.compareAtPriceRange)

        images = dto.images.map(ProductImage.init(dto:))
        options = dto.options.map(ProductOption.init(dto:))

        requiresSellingPlan = dto.requiresSellingPlan
        onlineStoreURL = URL(string: dto.onlineStoreUrl)

        media = dto.media.map(ProductMedia.init(dto:))
        variants = dto.variants.map(ProductVariant.init(dto:))

        collections = dto.collections
    }
}

extension PriceRange {
    init(dto: PriceRangeDTO) {
        min = Money(dto: dto.minVariantPrice)
        max = Money(dto: dto.maxVariantPrice)
    }
}

extension Money {
    init(dto: MoneyDTO) {
        amount = Decimal(string: dto.amount) ?? 0
        currencyCode = dto.currencyCode
    }
}

extension ProductImage {
    init(dto: ProductImageDTO) {
        id = dto.id
        url = URL(string: dto.url)
    }
}

extension ProductOption {
    init(dto: ProductOptionDTO) {
        id = dto.id
        name = dto.name
        values = dto.values
    }
}

extension ProductMedia {
    init(dto: ProductMediaDTO) {
        contentType = dto.mediaContentType
        image = MediaImage(dto: dto.image)
    }
}

extension MediaImage {
    init(dto: MediaImageDTO) {
        id = dto.id
        url = URL(string: dto.url)
        altText = dto.altText
        width = dto.width
        height = dto.height
    }
}

extension ProductVariant {
    init(dto: ProductVariantDTO) {
        id = dto.id
        title = dto.title
        quantityAvailable = dto.quantityAvailable
        isAvailableForSale = dto.availableForSale
        currentlyNotInStock = dto.currentlyNotInStock

        price = Money(dto: dto.price)
        compareAtPrice = dto.compareAtPrice.map(Money.init(dto:))

        sku = dto.sku
        selectedOptions = dto.selectedOptions.map { SelectedOption(name: $0.name, value: $0.value) }

        image = ProductImage(dto: dto.image)

        productId = dto.product.id
        productHandle = dto.product.handle
    }
}
