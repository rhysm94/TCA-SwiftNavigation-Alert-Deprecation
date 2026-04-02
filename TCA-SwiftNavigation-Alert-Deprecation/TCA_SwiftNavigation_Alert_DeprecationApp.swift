//
//  TCA_SwiftNavigation_Alert_DeprecationApp.swift
//  TCA-SwiftNavigation-Alert-Deprecation
//
//  Created by Rhys Morgan on 02/04/2026.
//

import ComposableArchitecture
import SwiftUI

@main
struct TCA_SwiftNavigation_Alert_DeprecationApp: App {
  static let store = Store(initialState: Feature.State()) {
    Feature()
  }

  var body: some Scene {
    WindowGroup {
      ContentView(store: Self.store)
    }
  }
}
