//
//  InfoViewController.swift
//  MyHabits
//
//  Created by Никита Морозов on 16.05.2026.
//

import UIKit

class InfoViewController: UIViewController {
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = TextConstants.infoTitleText
        label.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        
        return label
    }()
    
    private let infoTextLabel: UILabel = {
        let label = UILabel()
        label.text = TextConstants.infoContentText
        label.font = UIFont.systemFont(ofSize: 17, weight: .regular)
        label.textColor = .black
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        
        return label
    }()
    
    private let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsVerticalScrollIndicator = true
        
        return scrollView
    }()
    
    private let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        setupConstraints()
    }
    
    private func setupUI() {
        title = TextConstants.infoTitle
        view.backgroundColor = .systemBackground
        
        view.addSubview(titleLabel)
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(infoTextLabel)
    }
    
    private func setupConstraints() {
        let safeArea = view.safeAreaLayoutGuide
        
        var scrollViewBottomConstraint: NSLayoutConstraint!
        if #available(iOS 26.0, *) {
            scrollViewBottomConstraint = scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        } else {
            scrollViewBottomConstraint = scrollView.bottomAnchor.constraint(equalTo: safeArea.bottomAnchor)
        }
        
        NSLayoutConstraint.activate([
            //titleLabel
            titleLabel.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 15),
            titleLabel.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 15),
            titleLabel.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -15),
            titleLabel.heightAnchor.constraint(equalToConstant: 20),
            
            //scrollView
            scrollView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
            scrollView.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 15),
            scrollView.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -15),
            scrollViewBottomConstraint,
            
            //contentView
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            //infoTextLabel
            infoTextLabel.topAnchor.constraint(equalTo: contentView.topAnchor),
            infoTextLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            infoTextLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            infoTextLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }
}
