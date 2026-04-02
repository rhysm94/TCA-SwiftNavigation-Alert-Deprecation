//
//  ContentView.swift
//  TCA-SwiftNavigation-Alert-Deprecation
//
//  Created by Rhys Morgan on 02/04/2026.
//

import ComposableArchitecture
import SwiftUI

@Reducer
struct Feature {
  @Reducer
  enum Destination {
    @ReducerCaseIgnored
    case alert(AlertState<Alert>)

    @CasePathable
    enum Action {
      case alert(Alert)
    }

    @CasePathable
    enum Alert {
      case ok
      case reset
    }
  }

  @ObservableState
  struct State: Equatable {
    var okTapped = false
    @Presents var destination: Destination.State?
  }

  enum Action {
    case didTapPresentAlert
    case destination(PresentationAction<Destination.Action>)
  }

  var body: some ReducerOf<Self> {
    Reduce { state, action in
      switch action {
      case .didTapPresentAlert:
        state.destination = .alert(
          AlertState {
            TextState("Tap OK!")
          } actions: {
            ButtonState(action: .send(.ok)) {
              TextState("OK")
            }

            ButtonState(role: .destructive, action: .send(.reset)) {
              TextState("Reset")
            }
          }
        )
        return .none

      case .destination(.presented(.alert(.ok))):
        state.okTapped = true
        return .none

      case .destination(.presented(.alert(.reset))):
        state.okTapped = false
        return .none

      case .destination:
        return .none
      }
    }
    .ifLet(\.$destination, action: \.destination)
  }
}

extension Feature.Destination.State: Equatable {}

struct ContentView: View {
  @Bindable var store: StoreOf<Feature>

  var body: some View {
    VStack {
      Text("OK Tapped: \(store.okTapped)")

      Button("Show Alert") {
        store.send(.didTapPresentAlert)
      }
    }
    .alert($store.scope(state: \.$destination, action: \.destination).alert)
  }
}

#Preview {
  ContentView(
    store: Store(initialState: Feature.State()) {
      Feature()
    }
  )
}
