//
//  WebList.swift
//  MapAndWeb
//
//  Created by swu421 on 2025/11/25.
//

import SwiftUI

//Webサイトのデータの構造体
struct WebData: Identifiable{
    let id = UUID()
    let name: String
    let url: String
}

//Webサイトのリスト
let webList = [
    WebData(name: "相模女子大学", url: "https://www.sagami-wu.ac.jp"),
    WebData(name: "Apple", url: "https://www.apple.com"),
    WebData(name: "Google", url: "https://www.google.com")
]

struct WebList: View {
    var body: some View {
        NavigationView {
            List(webList)  { item in
                    Link(item.name, destination: URL(string: item.url)!)
                }
            .navigationTitle("おすすめサイト")
            }
        }
    }


#Preview {
    WebList()
}
