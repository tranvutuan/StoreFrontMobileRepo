//
//  ProductListView.swift
//  StoreFrontMobile
//
//  Created by Tony Tran on 2026-02-06.
//
import SwiftUI

struct CartView: View {
    @Environment(ProductStore.self) private var store

    private var groupedItems: [ProductState.CartItem] {
        store.state.groupedCartItems
    }

    private var totalAmount: Decimal {
        store.state.totalAmount
    }

    private var currencyCode: String {
        store.state.products.first?.priceRange.min.currencyCode ?? "CAD"
    }

    var body: some View {
        VStack {
            if groupedItems.isEmpty {
                Text("Your cart is empty")
                    .font(.headline)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            } else {
                List {
                    ForEach(groupedItems, id: \.id) { line in
                        CartRow(product: line.product, variant: line.variant, quantity: line.quantity)
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Total")
                            .font(.headline)
                        Spacer()
                        Text(totalText)
                            .font(.headline)
                    }
                    .padding(.horizontal)

                    Button {
                        // Checkout action
                    } label: {
                        Text("Checkout")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.accentColor)
                            .foregroundStyle(.white)
                            .cornerRadius(8)
                    }
                    .padding([.horizontal, .bottom])
                }
            }
        }
        .navigationTitle("Cart")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var totalText: String {
        "\(totalAmount) \(currencyCode)"
    }
}

private struct CartRow: View {
    @Environment(ProductStore.self) private var store

    let product: Product
    let variant: ProductVariant
    let quantity: Int

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            if let url = product.images.first?.url {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                            .frame(width: 64, height: 64)
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: 64, height: 64)
                            .clipped()
                    case .failure:
                            Image("placeHolder")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 64, height: 64)
                            .foregroundStyle(.secondary)
                    @unknown default:
                        EmptyView()
                    }
                }
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(product.title)
                    .font(.headline)

                
                    Text(variant.title)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                

                Text(priceText(for: product, variant: variant))
                    .font(.subheadline)
                    .fontWeight(.semibold)

                Text("Quantity: \(quantity)")
                    .font(.subheadline)

                HStack {
                    Stepper(value: quantityBinding, in: 1...99) {
                        Text("Qty: \(quantity)")
                    }
                    .labelsHidden()

                    Spacer()

                    Button(role: .destructive) {
                        remove()
                    } label: {
                        Text("Remove")
                            .font(.caption)
                    }
                }
                .padding(.top, 4)
            }
        }
        .padding(.vertical, 4)
    }

    private var quantityBinding: Binding<Int> {
        Binding(
            get: { quantity },
            set: { newValue in
                updateQuantity(to: newValue)
            }
        )
    }

    private func updateQuantity(to newQuantity: Int) {
        let currentCount = store.state.cartItems.filter { $0.product.id == product.id && $0.variant.id == variant.id }.count

        if newQuantity > currentCount {
            let diff = newQuantity - currentCount
            
            for _ in 0..<diff {
                store.send(.addToCart(product, variant))
            }
        } else if newQuantity < currentCount {
            store
                .send(
                    .removeItem(product, variant)
                )
        }
    }

    private func remove() {
        store.send(.removeAllItems(product, variant))
    }

    private func priceText(for product: Product, variant: ProductVariant?) -> String {
        let currency: String
        let price: Decimal

        if let variant {
            price = variant.price.amount
            currency = variant.price.currencyCode
        } else if let firstVariant = product.variants.first {
            price = firstVariant.price.amount
            currency = firstVariant.price.currencyCode
        } else {
            price = product.priceRange.min.amount
            currency = product.priceRange.min.currencyCode
        }

        return "\(price) \(currency)"
    }
}
