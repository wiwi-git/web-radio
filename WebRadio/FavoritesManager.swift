//
//  FavoritesManager.swift
//  WebRadio
//
//  Created by 위대연 on 8/29/26.
//

import Foundation
internal import Combine

final class FavoritesManager: ObservableObject {
    static let shared = FavoritesManager()
    
    @Published private(set) var favorites: [RadioStation] = []

     private init() {
         load()
     }

     func toggle(_ station: RadioStation) {
         print("toggle! - \(station.name)")
         if let index = favorites.firstIndex(where: { $0.stationuuid == station.stationuuid }) {
             favorites.remove(at: index)
         } else {
             favorites.append(station)
         }
         save()
     }

     func isFavorite(_ stationUUID: String) -> Bool {
         favorites.contains { $0.stationuuid == stationUUID }
     }

     private func save() {
         do {
             let data = try JSONEncoder().encode(favorites)
             UserDefaults.standard.set(data, forKey: UserDefaultsKeys.favoritesArray)
         } catch {
             print("즐겨찾기 저장 실패: \(error)")
         }
     }

     private func load() {
         guard let data = UserDefaults.standard.data(forKey: UserDefaultsKeys.favoritesArray) else { return }
         do {
             favorites = try JSONDecoder().decode([RadioStation].self, from: data)
         } catch {
             print("즐겨찾기 불러오기 실패: \(error)")
         }
     }
}
