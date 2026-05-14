//
//  ImageCollection.swift
//  TestUIImage
//

import UIKit

struct ImageCollection {
    let arr: [UIImage]
//    let arr: [String]

    init() {
        self.arr = (66...76).map { UIImage(named: "test5 \($0)")! }
//        self.arr = (66...76).map { "test5 \($0)" }
    }
}
