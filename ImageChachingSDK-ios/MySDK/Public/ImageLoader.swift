//
//  ImageLoader.swift
//  MySDK
//
//  Created by Bhushan on 16/04/26.
//

import Foundation
import UIKit

public final class ImageLoader {
    
    public static let shared = ImageLoader()
    
    private init() {}
    
    public func load(url: URL, into imageView: UIImageView) {
        
        let key = url.absoluteString
        
        // 1. Check cache
        if let cachedImage = ImageCache.shared.get(for: key) {
            imageView.image = cachedImage
            return
        }
        
        // Before network call
        if let diskImage = DiskCache.shared.load(for: key) {
            imageView.image = diskImage
            ImageCache.shared.set(diskImage, for: key)
            return
        }
        // 2. Download
        NetworkManager.downloadImage(from: url) { image in
            
            guard let image = image else { return }
            
            // 3. Cache it
            ImageCache.shared.set(image, for: key)
            
            imageView.image = image
        }
    }
}
