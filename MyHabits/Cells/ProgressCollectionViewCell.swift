//
//  ProgressCollectionViewCell.swift
//  MyHabits
//
//  Created by Никита Морозов on 21.05.2026.
//

import UIKit

class ProgressCollectionViewCell: UICollectionViewCell {
    
    private let motivationLabel: UILabel = {
        let label = UILabel()
        label.text = TextConstants.motivation
        label.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        label.textColor = .systemGray
        label.translatesAutoresizingMaskIntoConstraints = false
        
        return label
    }()
    
    private let progressView: UIProgressView = {
        let progressView = UIProgressView()
        progressView.progressTintColor = .violet
        progressView.trackTintColor = .systemGray4
        progressView.translatesAutoresizingMaskIntoConstraints = false
        
        
        return progressView
    }()
    
    private let progressLabel: UILabel = {
        let label = UILabel()
        label.textColor = .systemGray
        label.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        label.translatesAutoresizingMaskIntoConstraints = false
        
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        let cornerRadius = progressView.frame.height
        progressView.layer.cornerRadius = cornerRadius
        progressView.clipsToBounds = true
        progressView.subviews.forEach { subview in
            subview.layer.cornerRadius = cornerRadius
            subview.clipsToBounds = true
        }
    }
    
    private func setupUI() {
        contentView.addSubview(motivationLabel)
        contentView.addSubview(progressView)
        contentView.addSubview(progressLabel)
        
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 12
        contentView.layer.shadowColor = UIColor.black.cgColor
        contentView.layer.shadowOpacity = 0.1
        contentView.layer.shadowOffset = CGSize(width: 0, height: 2)
        contentView.layer.shadowRadius = 4
        
        NSLayoutConstraint.activate([
            //motivationLabel
            motivationLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            motivationLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
        
            //progressLabel
            progressLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            progressLabel.centerYAnchor.constraint(equalTo: motivationLabel.centerYAnchor),
            
            //progressView
            progressView.topAnchor.constraint(equalTo: motivationLabel.bottomAnchor, constant: 12),
            progressView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16),
            progressView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            progressView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            progressView.heightAnchor.constraint(equalToConstant: 7)
        ])
    }
    
    func configure(progress: Float) {
        progressView.progress = progress / 100
        progressLabel.text = "\(Int(progress))%"
    }
}
