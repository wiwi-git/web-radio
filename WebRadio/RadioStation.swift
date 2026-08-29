//
//  RadioStation.swift
//  WebRadio
//
//  Created by 위대연 on 8/27/26.
//

import SwiftUI

struct RadioStation: Codable, Identifiable, Hashable {
    var id: String { stationuuid }
    let stationuuid: String
    let name: String
    let url_resolved: String
    let favicon: String
    let tags: String
    let countrycode: String
    let codec: String
    let bitrate: Int
}


