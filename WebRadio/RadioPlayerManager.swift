//
//  RadioPlayerManager.swift
//  WebRadio
//
//  Created by 위대연 on 8/27/26.
//


import SwiftUI
internal import Combine
import AVFoundation
import MediaPlayer

@MainActor
final class RadioPlayerManager: ObservableObject {

    @Published var currentStation: RadioStation?
    @Published var isPlaying: Bool = false
    
    private var player: AVPlayer?
    private let api = RadioBrowserAPI()
    
    static let shared : RadioPlayerManager = .init()

    private init() {
        configureAudioSession()
        configureRemoteCommandCenter()
    }
    

    private func configureAudioSession() {
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playback, mode: .default, options: [])
            try session.setActive(true)
        } catch {
            print("AVAudioSession 설정 실패: \(error)")
        }
    }
    
    private func updateNowPlayingInfo(for station: RadioStation) {
        var nowPlayingInfo: [String: Any] = [
            MPMediaItemPropertyTitle: station.name,
            MPMediaItemPropertyArtist: "\(station.countrycode) · \(station.codec) \(station.bitrate)kbps"
        ]
        nowPlayingInfo[MPNowPlayingInfoPropertyIsLiveStream] = true
        MPNowPlayingInfoCenter.default().nowPlayingInfo = nowPlayingInfo
    }

    private func configureRemoteCommandCenter() {
        let commandCenter = MPRemoteCommandCenter.shared()

        commandCenter.playCommand.addTarget { [weak self] _ in
            self?.player?.play()
            self?.isPlaying = true
            return .success
        }

        commandCenter.pauseCommand.addTarget { [weak self] _ in
            self?.player?.pause()
            self?.isPlaying = false
            return .success
        }
    }
    
    func play(station: RadioStation) {
        guard let url = URL(string: station.url_resolved) else { return }

        let item = AVPlayerItem(url: url)
        player = AVPlayer(playerItem: item)
        player?.play()

        currentStation = station
        isPlaying = true

//        api.registerClick(stationUUID: station.stationuuid)
        updateNowPlayingInfo(for: station)
    }

    func stop() {
        player?.pause()
        player = nil
        isPlaying = false
    }

    func togglePlayPause() {
        guard let player else { return }
        if isPlaying {
            player.pause()
        } else {
            player.play()
        }
        isPlaying.toggle()
    }


    
}
