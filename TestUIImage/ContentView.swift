//
//  ContentView.swift
//  TestUIImage
//
//  Created by Nikita Yasenik on 13.05.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var showGallery = false

    var body: some View {
        Button("Open Gallery") {
            showGallery = true
        }
        .sheet(isPresented: $showGallery) {
            ImageGalleryView()
        }
    }
}

#Preview {
    ContentView()
}
