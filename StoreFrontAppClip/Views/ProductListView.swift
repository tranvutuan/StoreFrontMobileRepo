//
//  ProductListView.swift
//  StoreFrontMobile
//
//  Created by Tony Tran on 2026-02-06.
//

import SwiftUI

struct ProductListView: View {
    @Environment(NavigationCoordinator.self) private var navigationCoordinator
    @Environment(ProductStore.self) private var store
    
    private let columns = [GridItem(.flexible(), spacing: 12),
                           GridItem(.flexible(), spacing: 12)]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 20) {
                ForEach(store.state.products, id: \.id) { product in
                    Button {
                        store.send(.onTap(product))
                    } label: {
                        ProductView(product: product)
                    }
                }
            }
        }
        .navigationTitle("Products")
        .navigationBarTitleDisplayMode(.inline)
        .padding(.horizontal, 10)
    }
}
    
struct ProductView: View {
    let product: Product
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Spacer().frame(height: 8)
            Text(product.title)
                .foregroundStyle(.gray)
            if let url = product.images.first?.url {
                AsyncImage(url: url) { phase in
                    switch phase {
                        case .empty:
                            ProgressView()
                                .frame(maxWidth: .infinity)
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(maxWidth: .infinity)
                                .clipped()
                        case .failure:
                            Image("placeHolder")
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: .infinity)
                                .foregroundStyle(.secondary)
                        @unknown default:
                            EmptyView()
                    }
                }
                .padding(.horizontal, 4)
            }
            Text("\(product.priceRange.min.amount)-\(product.priceRange.max.amount)")
        }
        .multilineTextAlignment(.leading)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 4)
        .padding(.bottom, 8)
        .overlay(
            RoundedRectangle(cornerRadius: 2)
                .stroke(.black, lineWidth: 0.5)
        )
    }
}
