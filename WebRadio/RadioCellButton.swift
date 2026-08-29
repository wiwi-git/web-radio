//
//  RadioCellButton.swift
//  WebRadio
//
//  Created by 위대연 on 8/29/26.
//


import SwiftUI

struct RadioCellButton: View {
    let station: RadioStation
    var action : () -> Void
    var selected: Bool
    var isPlaying: Bool
    
    var body: some View {
        Button {
            action()
        } label: {
            HStack {
                VStack(alignment: .leading) {
                    Text(station.name)
                        .font(.headline)
                    Text("\(station.codec) · \(station.bitrate)kbps · \(station.tags)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                if selected {
                    Image(systemName: isPlaying ? "speaker.wave.2.fill" : "pause.fill")
                }
            }
        }
        .buttonStyle(.plain)
    }
}
