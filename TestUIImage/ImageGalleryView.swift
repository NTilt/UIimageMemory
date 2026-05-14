//
//  ImageGalleryView.swift
//  TestUIImage
//

import SwiftUI

struct ImageGalleryView: View {
    @StateObject private var viewModel = ImageCollectionViewModel()
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(viewModel.collection.arr, id: \.self) { name in
                        Image(uiImage: name)
//                        Image(uiImage: UIImage(named: name)!)
                            .resizable()
                            .scaledToFit()
                    }
                }
                .padding()
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                    }
                }
            }
        }
    }
}

#Preview {
    ImageGalleryView()
}
