//
//  ContentView.swift
//  WebRadio
//
//  Created by 위대연 on 8/27/26.
//

import SwiftUI

enum Screen {
    case favorites
    case korean
}

struct ContentView: View {
    @State private var path = NavigationPath()
    
    var body: some View {
//        RadioListView()
        NavigationStack(path: $path) {
            HomeView(path: $path)
                .navigationDestination(for: Screen.self) { screen in
                    switch screen {
                    case .favorites:
                        FavoritesView()
                    case .korean:
                        RadioListView()
                    }
                }
        }
    }
}

#Preview {
    ContentView()
}
