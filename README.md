# ProductExperience (App Clip)

## Overview

This project is an App Clip-based shopping experience that allows users to:

-   View a list of products
-   Navigate to product details
-   Add items to cart
-   Manage cart contents

The app is built using SwiftUI and follows a Model--View--Intent (MVI) architecture combined with the Coordinator pattern for navigation.

------------------------------------------------------------------------

## Setup Instructions

### Requirements

-   Xcode 15+
-   iOS 17+
-   Swift 5.9+

### Steps to Run

1.  Clone the repository: git clone `https://github.com/tranvutuan/StoreFrontMobileRepo`

2.  Open the project in Xcode.

3.  Select the App Clip target.

4.  Run on a simulator or physical device.
                                                        
5.  If necessary, update the invocation URL to `https://shop.reactivapp.com/product/unisex-hoodie` to test the loading state.

------------------------------------------------------------------------

## Architecture Decisions

### MVI over MVVM

The project follows an unidirectional data flow pattern:

View → Intent → Store → Reducer → New State → View

Why MVI?
- Predictable state transitions - Centralized statemanagement
- Clear separation between UI and business logic
- Improved testability

Key Components:
- State: Represents the entire UI state (products, cart items, errors, navigation state).
- Intent: Represents user actions.
- Store: Single source of truth.
- Reducer: Pure function that mutates state based on actions.

------------------------------------------------------------------------

### Coordinator Pattern

Navigation logic is separated from state management.

Benefits:
- Store focuses only on business logic.
- Cleaner architecture.
- Better deep link handling/url invocation.

------------------------------------------------------------------------

### Cart Design

Cart state is stored inside ProductState.

Includes:
                                                            
- Add/remove item logic
- Quantity handling
- Duplicateproduct handling - Business constraints.T his logic can be tested independently from UI.

------------------------------------------------------------------------

### Async Data Loading

Networking uses Swift Concurrency:

-   async/await
-   Safe cancellation handling
-   Proper error handling
-   Graceful loading and error states

------------------------------------------------------------------------

## Time Spent

Approximately 9 hours total:

1.  Researching App Clip vs Regular App
2.  Architecture design (MVI + Coordinator)
3.  Network layer implementation
4.  Building Product, Detail, and Cart views
5.  Debugging cart edge cases

------------------------------------------------------------------------

## Trade-offs

-   AsyncImage used without caching.
-   No retry logic implemented.
-   Limited deep link return flow.

------------------------------------------------------------------------

## Weakest Part of the App

1.  Cart icon does not display badge count.
2.  Deep link flow: product/{product-handle} url -> Product Detail -> Add Item -> Cart -> End. Users cannot return to product list after deep link invocation.

------------------------------------------------------------------------

## Improvements with More Time

1.  Implement image caching ( either using 3rd party or implement our own caching mechanism)
2.  Add retry logic for network calls.
3.  Add network reachability.
4.  Improve error messaging (network fails or no internet connection).
5.  Add accessibility support.
6.  Support Dark Mode and Light Mode.
7.  Expand unit testing coverage.

------------------------------------------------------------------------
