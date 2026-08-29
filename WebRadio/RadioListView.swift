//
//  RadioListView.swift
//  WebRadio
//
//  Created by 위대연 on 8/27/26.
//

import SwiftUI


struct RadioListView: View {
    @State private var stations: [RadioStation] = []
    @State private var isLoading = false
    @State private var errorMessage: String?
    
    @StateObject private var playerManager = RadioPlayerManager.shared
    
    @ObservedObject private var favoritesManager = FavoritesManager.shared

    private let api = RadioBrowserAPI()
    
    var body: some View {
        
        List {
            if let errorMessage {
                Text(errorMessage)
                    .foregroundStyle(.red)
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
        .navigationTitle("한국 라디오")
        .overlay {
            if isLoading {
                ProgressView()
            }
        }
        .task {
            await loadStations()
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
    
    private func loadStations() async {
        isLoading = true
        
        defer { isLoading = false }
        do {
            stations = try await api.searchStations(countryCode: "KR")
        } catch {
            errorMessage = "방송국 목록을 불러오지 못했습니다: \(error.localizedDescription)"
        }
    }
}


