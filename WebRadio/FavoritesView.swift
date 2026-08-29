//
//  FavoritesView.swift
//  WebRadio
//
//  Created by 위대연 on 8/28/26.
//

import SwiftUI

struct FavoritesView: View {
    @State private var stations: [RadioStation] = []
    
    @State private var isLoading = false
    @StateObject private var playerManager = RadioPlayerManager.shared
    @ObservedObject private var favoritesManager = FavoritesManager.shared
    
    private let api = RadioBrowserAPI()
    
    var body: some View {
        
        List {
            if stations.isEmpty {
                Text("다른 메뉴에서 즐겨찾기를 추가해주세요.")
            }
            
            ForEach(stations) { station in
                HStack {
                    Button {
                        favoritesManager.toggle(station)
                    } label: {
                        favoritesManager.isFavorite(station.id)
                        ? Image(systemName: "star.fill") : Image(systemName: "star")
                    }
                    .buttonStyle(.plain)

                    RadioCellButton(
                        station: station,
                        action: {
                            playerManager.play(station: station)
                        },
                        selected: playerManager.currentStation?.id == station.id,
                        isPlaying: playerManager.isPlaying
                    )
                }
            }
        }
        .navigationTitle("Favorites")
        .overlay {
            if isLoading {
                ProgressView()
            }
        }
        .task {
            self.stations = self.favoritesManager.favorites
        }
        .safeAreaInset(edge: .bottom) {
            if let current = playerManager.currentStation {
                HStack {
                    Text(current.name)
                        .font(.subheadline)
                    Spacer()
                    Button {
                        playerManager.togglePlayPause()
                    } label: {
                        Image(systemName: playerManager.isPlaying ? "pause.fill" : "play.fill")
                    }
                }
                .padding()
                .background(.thinMaterial)
            }
        }
    }
}

#Preview {
    FavoritesView()
}
