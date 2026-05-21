//
//  CircleCheckBox.swift
//  MyHabits
//
//  Created by Никита Морозов on 21.05.2026.
//

import Foundation
import UIKit

class CircleCheckBox: UIButton {
    
    let checkedImage = UIImage(systemName: "checkmark.circle.fill")
    let uncheckedImage = UIImage(systemName: "circle")
    
    var isChecked: Bool = false {
        didSet {
            updateImage()
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setup() {
        self.addTarget(self, action: #selector(buttonClicked), for: .touchUpInside)
        self.isChecked = false
        self.tintColor = .systemBlue
        
        imageView?.contentMode = .scaleAspectFit
        self.contentVerticalAlignment = .fill
        self.contentHorizontalAlignment = .fill
        self.configuration = nil
        
        updateImage()
    }
    
    private func updateImage() {
        let symbolName = isChecked ? "checkmark.circle.fill" : "circle"
        
        let config = UIImage.SymbolConfiguration(pointSize: 20, weight: .light)
        let image = UIImage(systemName: symbolName, withConfiguration: config)
        self.setImage(image, for: .normal)
    }
    
    @objc func buttonClicked() {
        guard !self.isEnabled else { return }
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
        } completion: { _ in
            UIView.animate(withDuration: 0.1) {
                self.transform = .identity
            }
        }
        isChecked.toggle()
    }
}
