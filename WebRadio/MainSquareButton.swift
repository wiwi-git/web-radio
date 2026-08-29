//
//  MainSquareButton.swift
//  WebRadio
//
//  Created by 위대연 on 8/28/26.
//


import SwiftUI

struct MainSquareButton: View {
    var action: @MainActor () -> Void
    var title: String
    var width: CGFloat?
    var color: Color
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .foregroundStyle(.white)
                .frame(width: width, height: width)
                .background(color)
                .clipShape(RoundedRectangle(cornerRadius: 20))
        }
    }
}
