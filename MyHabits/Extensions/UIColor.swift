//
//  UIColor.swift
//  MyHabits
//
//  Created by Никита Морозов on 16.05.2026.
//

import Foundation
import UIKit

extension UIColor {
    static var random: UIColor = {
        return UIColor(
            red: .random(in: 0...1),
            green: .random(in: 0...1),
            blue: .random(in: 0...1),
            alpha: 1.0
        )
    }()
}
