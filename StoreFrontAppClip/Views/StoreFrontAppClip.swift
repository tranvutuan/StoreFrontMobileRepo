//
//  StoreFrontAppClip.swift
//  StoreFrontAppClip
//
//  Created by Tony Tran on 2026-02-06.
//

import SwiftUI

@main
struct StoreFrontAppClipApp: App {
    @State private var navigationCoordinator = NavigationCoordinator()
    @State var store: ProductStore = ProductStore.init(service: NetworkService())

    var body: some Scene {
        WindowGroup {
            ContentView()
                .task {
                    store.send(.onAppear)
                }
                .environment(navigationCoordinator)
                .environment(store)
                .onContinueUserActivity(NSUserActivityTypeBrowsingWeb) { activity in
                    guard let url = activity.webpageURL else { return }
                    
                    navigationCoordinator.handleURL(url: url)
                }
        }
    }
}
