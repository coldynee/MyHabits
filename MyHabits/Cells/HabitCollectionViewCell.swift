//
//  HabitCollectionViewCell.swift
//  MyHabits
//
//  Created by Никита Морозов on 21.05.2026.
//

import UIKit

protocol HabitCellDelegate: AnyObject {
    func didTapCheckButton(for habit: Habit)
}

class HabitCollectionViewCell: UICollectionViewCell {
    
    weak var delegate: HabitCellDelegate?
    private var currentHabit: Habit?
    
    private let habitNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
        label.numberOfLines = 0
        
        return label
    }()
    
    private let habitTimeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 12, weight: .regular)
        label.textColor = .systemGray2
        
        return label
    }()
    
    private let habitScoreLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 13, weight: .regular)
        label.textColor = .systemGray
        
        return label
    }()
    
    private let habitIsTakenButton = CircleCheckBox(frame: .zero)
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setupUI()
        setupActions()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        contentView.addSubview(habitNameLabel)
        contentView.addSubview(habitTimeLabel)
        contentView.addSubview(habitScoreLabel)
        contentView.addSubview(habitIsTakenButton)
        
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 12
        contentView.layer.shadowColor = UIColor.black.cgColor
        contentView.layer.shadowOpacity = 0.1
        contentView.layer.shadowOffset = CGSize(width: 0, height: 2)
        contentView.layer.shadowRadius = 4
        
        habitIsTakenButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            //habitNameLabel
            habitNameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            habitNameLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            habitNameLabel.trailingAnchor.constraint(equalTo: habitIsTakenButton.leadingAnchor, constant: -12),
            
            //habitTimeLabel
            habitTimeLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            habitTimeLabel.topAnchor.constraint(equalTo: habitNameLabel.bottomAnchor, constant: 8),
            habitTimeLabel.trailingAnchor.constraint(equalTo: habitIsTakenButton.leadingAnchor, constant: -12),
            
            //habitScoreLabel
            habitScoreLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            habitScoreLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),
            habitScoreLabel.trailingAnchor.constraint(equalTo: habitIsTakenButton.leadingAnchor, constant: -12),
            
            //habitIsTakenButton
            habitIsTakenButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            habitIsTakenButton.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            habitIsTakenButton.widthAnchor.constraint(equalToConstant: 40),
            habitIsTakenButton.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    private func setupActions() {
        habitIsTakenButton.addTarget(self, action: #selector(checkButtonTapped), for: .touchUpInside)
    }
    
    @objc private func checkButtonTapped(_ sender: UIButton) {
        guard let habit = currentHabit else { return }
        
        if habit.isAlreadyTakenToday {
            habitIsTakenButton.isChecked = true
            
            return
        }
        
        delegate?.didTapCheckButton(for: habit)
    }
    
    func configure(name: String, time: String, score: String, isTaken: Bool, color: UIColor, habit: Habit) {
        habitNameLabel.text = name
        habitNameLabel.textColor = color
        habitTimeLabel.text = time
        habitScoreLabel.text = score
        habitIsTakenButton.isChecked = isTaken
        habitIsTakenButton.tintColor = color
        currentHabit = habit
        
        habitIsTakenButton.isChecked = isTaken
    }
}
