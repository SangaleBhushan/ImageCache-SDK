//
//  DiskCache.swift
//  MySDK
//
//  Created by Bhushan on 16/04/26.
//

import Foundation
import UIKit 
final class DiskCache {
    
    static let shared = DiskCache()
    
    private init() {}
    
    private func filePath(for key: String) -> URL {
        let fileName = key.replacingOccurrences(of: "/", with: "_")
        let dir = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first!
        return dir.appendingPathComponent(fileName)
    }
    
    func save(image: UIImage, for key: String) {
        let url = filePath(for: key)
        if let data = image.pngData() {
            try? data.write(to: url)
        }
    }
    
    func load(for key: String) -> UIImage? {
        let url = filePath(for: key)
        guard let data = try? Data(contentsOf: url) else { return nil }
        return UIImage(data: data)
    }
}
