//
//  UIImageView+Extension.swift
//  MySDK
//
//  Created by Bhushan on 16/04/26.
//

import Foundation
import UIKit

public extension UIImageView {
    
    func setImage(from urlString: String) {
        guard let url = URL(string: urlString) else { return }
        ImageLoader.shared.load(url: url, into: self)
    }
}
