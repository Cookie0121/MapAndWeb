//
//  SagamiMap.swift
//  MapAndWeb
//
//  Created by swu421 on 2025/11/25.
//

import SwiftUI
//MapKitのフレームワーク
import MapKit

// 35.532706832022896, 139.4299466243956
// 35.534099740069585, 139.43405268575887
extension CLLocationCoordinate2D{
    static let sagami = CLLocationCoordinate2D(latitude: 35.532706832022896, longitude: 139.4299466243956)
    static let hall = CLLocationCoordinate2D(latitude: 35.534099740069585, longitude: 139.43405268575887)
}
struct SagamiMap: View {
    var body: some View {
        
        //地図の表示
        Map(){
            Marker("相模女子大学", systemImage: "graduationcap.fill", coordinate: .sagami)
                .tint(.blue)
            Marker("グリーンホール", systemImage: "music.note", coordinate: .hall)

        }
    }
}

#Preview {
    SagamiMap()
}
