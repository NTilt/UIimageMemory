//
//  ImageCollectionViewModel.swift
//  TestUIImage
//

import SwiftUI
import Combine

@MainActor
final class ImageCollectionViewModel: ObservableObject {
    let collection = ImageCollection()

    deinit {
        print("test$ deinit")
    }
}
