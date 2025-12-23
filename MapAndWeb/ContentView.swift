//
//  ContentView.swift
//  MapAndWeb
//
//  Created by swu421 on 2025/11/25.
//

import SwiftUI

struct ContentView: View {
    @State private var tag = 1
    var body: some View {
        TabView(selection: $tag) {
            SagamiMap()
                .tabItem{
                    Image(systemName: "map.fill")
                Text("マップ")
            }.tag(1)
            WebList()
                .tabItem{
                    Image(systemName: "link")
                    Text("リンク")
                }.tag(2)
        }
    }
}

#Preview {
    ContentView()
}
