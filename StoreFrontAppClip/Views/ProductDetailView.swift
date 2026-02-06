//
//  ProductListView.swift
//  StoreFrontMobile
//
//  Created by Tony Tran on 2026-02-06.
//

import SwiftUI

struct ProductDetailView: View {
    @Environment(NavigationCoordinator.self) private var navigationCoordinator
    @Environment(ProductStore.self) private var store
    
    let name: String
    
    @State private var selectedVariantID: String?
    
    var body: some View {
        let product = store.state.products.first(where: { $0.handle == name })
        
        if let product {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    
                    // Image
                    if let url = product.images.first?.url {
                        AsyncImage(url: url) { phase in
                            switch phase {
                                case .empty:
                                    ProgressView()
                                        .frame(maxWidth: .infinity, minHeight: 200)
                                case .success(let image):
                                    image
                                        .resizable()
                                        .scaledToFill()
                                        .frame(maxWidth: .infinity, minHeight: 200)
                                        .clipped()
                                case .failure:
                                    Image("placeHolder")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(maxWidth: .infinity, minHeight: 200)
                                        .foregroundStyle(.secondary)
                                @unknown default:
                                    EmptyView()
                            }
                        }
                    }
                    
                    Text(product.title)
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    if !product.variants.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Size")
                                .font(.headline)
                            
                            Picker("Size", selection: $selectedVariantID) {
                                ForEach(product.variants, id: \.id) { variant in
                                    Text(variant.title).tag(Optional(variant.id))
                                }
                            }
                            .onAppear {
                                if selectedVariantID == nil {
                                    selectedVariantID = product.variants.first?.id
                                }
                            }
                        }
                    }
                    
                    if let priceText = priceText(for: product) {
                        Text(priceText)
                            .font(.title3)
                            .fontWeight(.semibold)
                    }
                    
                    Text(product.description)
                        .font(.body)
                        .foregroundStyle(.secondary)

                    Button {
                        // Resolve the currently selected variant. If for some
                        // reason there is no variant available, do nothing.
                        let selected: ProductVariant?
                        if let id = selectedVariantID {
                            selected = product.variants.first(where: { $0.id == id })
                        } else {
                            selected = product.variants.first
                        }

                        guard let variant = selected else { return }

                        store.send(.addToCart(product, variant))
                    } label: {
                        Text("Add to Cart")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.accentColor)
                            .foregroundStyle(.white)
                            .cornerRadius(8)
                    }
                    
                    Spacer()
                }
                .padding()
                .navigationTitle(product.title)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    Button {
                        store.send(.viewCart)
                    } label: {
                        Image(systemName: "cart")
                    }
                }
            }
        } else {
            Text("Product not found")
                .font(.headline)
                .foregroundStyle(.secondary)
        }
    }
    
    private func priceText(for product: Product) -> String? {
        let variants = product.variants
        let variant: ProductVariant?
        
        if let id = selectedVariantID {
            variant = variants.first(where: { $0.id == id })
        } else {
            variant = variants.first
        }
        
        if let variant {
            return "\(variant.price.amount.description) \(variant.price.currencyCode)"
        } else {
            return "\(product.priceRange.min.amount.description) \(product.priceRange.min.currencyCode)"
        }
    }
}
