//
//  ContentView.swift
//  StoreFrontAppClip
//
//  Created by Tony Tran on 2026-02-06.
//

import SwiftUI

struct ContentView: View {
    @Environment(NavigationCoordinator.self) private var navigationCoordinator
    @Environment(ProductStore.self) private var store

    var body: some View {
        @Bindable var navigationCoordinator = navigationCoordinator
        
        NavigationStack(path: $navigationCoordinator.path) {
            rootView(navigationCoordinator.root)
                .navigationDestination(for: ScreenName.self) { name in
                    view(name)
                }
        }
        .alert("Error", isPresented: .constant(store.state.errorMessage.isEmpty == false), actions: {
            Button("OK") {
                store.send(.dismissError)
            }
        }, message: {
            Text(store.state.errorMessage)
        })
        .onChange(of: store.route) { oldValue, route in
            defer { store.send(.didRoute) }
            
            if case let .showProductDetails(handle) = route {
                navigationCoordinator.push(.productDetails(handle: handle))
            } else if case .showCart = route {
                navigationCoordinator.push(.cartView)
            }
        }
    }
}

private extension ContentView {
    @ViewBuilder private func rootView(_ name: ScreenName) -> some View {
        view(name)
    }
    
    @ViewBuilder private func view(_ name: ScreenName) -> some View {
        if store.state.isLoading {
            ProgressView("Loading…")
        } else if case let .productDetails(handle) = name {
            ProductDetailView(name: handle)
        } else if case let .invalid(reason) = name {
            Text("\(reason.message)")
        } else if case .cartView = name {
            CartView()
        } else if case .productList = name {
            ProductListView()
        }
    }
}
