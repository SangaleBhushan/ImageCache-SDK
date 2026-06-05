//
//  NetworkManager.swift
//  MySDK
//
//  Created by Bhushan on 16/04/26.
//

import Foundation
import UIKit 
final class NetworkManager {
    
    static func downloadImage(from url: URL, completion: @escaping (UIImage?) -> Void) {
        
        URLSession.shared.dataTask(with: url) { data, _, _ in
            
            guard let data = data,
                  let image = UIImage(data: data) else {
                completion(nil)
                return
            }
            
            DispatchQueue.main.async {
                completion(image)
            }
            
        }.resume()
    }
}
