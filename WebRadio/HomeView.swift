//
//  HomeView.swift
//  WebRadio
//
//  Created by 위대연 on 8/28/26.
//

import SwiftUI

struct HomeView: View {
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 32) {
            Text("Web Radio")
                .font(.largeTitle)
                .fontWeight(.bold)

            HStack(spacing: 20) {
                MainSquareButton(action: {
                    path.append(Screen.favorites)
                }, title: "Favorites", width: 120, color: Color.orange)
                
                MainSquareButton(action: {
                    path.append(Screen.korean)
                }, title: "ko-broad", width: 120, color: Color.teal)
            }
        }
    }
}

#Preview {
    HomeView(path: .constant(NavigationPath()))
}
