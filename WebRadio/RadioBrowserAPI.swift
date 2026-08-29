//
//  RadioBrowserAPI.swift
//  WebRadio
//
//  Created by 위대연 on 8/27/26.
//


import SwiftUI

final class RadioBrowserAPI {
    // Radio-Browser는 여러 미러 서버를 쓰지만, 예시 단순화를 위해
    // 고정 서버 하나를 사용. 실제 앱에서는 /json/servers 로
    // 살아있는 서버 목록을 먼저 받아온 뒤 랜덤/우선순위로 고르는 걸 권장.
    private var baseURL = "https://de1.api.radio-browser.info/json"
    
    func getRadioServer() async throws {
        let url = URL(string: "https://all.api.radio-browser.info/json/servers")
        
        var request = URLRequest(url: url!)
        request.setValue("MyRadioApp/1.0", forHTTPHeaderField: "User-Agent")

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        let servers = try JSONDecoder().decode([RadioServer].self, from: data)
        
        guard servers.count > 0 else {
            print("error: 현재 radio-browser 서버가 운영중이지 않음")
            return
        }
        
        self.baseURL = servers[0].name + "/json"
    }

    /// 국가 코드로 방송국 검색 (예: "KR", "US")
    func searchStations(countryCode: String, limit: Int = 99) async throws -> [RadioStation] {
        guard let url = URL(
            string: "\(baseURL)/stations/bycountrycodeexact/\(countryCode)?limit=\(limit)&hidebroken=true&order=clickcount&reverse=true"
        ) else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        // Radio-Browser는 User-Agent 헤더를 요구하는 경우가 있어 명시해준다
        request.setValue("MyRadioApp/1.0", forHTTPHeaderField: "User-Agent")

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode([RadioStation].self, from: data)
    }

    /// 재생 시 클릭 카운트를 서버에 알려주는 엔드포인트 (선택 사항)
    func registerClick(stationUUID: String) {
        guard let url = URL(string: "\(baseURL)/url/\(stationUUID)") else { return }
        URLSession.shared.dataTask(with: url).resume()
    }
}
