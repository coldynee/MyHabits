//
//  HabitsViewController.swift
//  MyHabits
//
//  Created by Никита Морозов on 16.05.2026.
//

import UIKit

class HabitsViewController: UIViewController {

    enum Sections: Int, CaseIterable {
        case progress
        case habits
    }
    
    private lazy var habitCollectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        collectionView.backgroundColor = .white
        collectionView.dataSource = self
        collectionView.delegate = self
        
        collectionView.register(ProgressCollectionViewCell.self, forCellWithReuseIdentifier: "ProgressCell")
        collectionView.register(HabitCollectionViewCell.self, forCellWithReuseIdentifier: "HabitCell")
        
        return collectionView
    }()
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        setupNavigationBar()
        setupCollectionView()
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(refreshData),
            name: NSNotification.Name("HabitsDataDidChange"),
            object: nil
        )
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        refreshData()
        navigationController?.navigationBar.prefersLargeTitles = true
        title = TextConstants.today
    }
    
    @objc private func refreshData() {
        habitCollectionView.reloadData()
    }
    
    private func setupNavigationBar() {
        navigationController?.navigationBar.tintColor = UIColor(named: "Violet")
        navigationItem.largeTitleDisplayMode = .always
        
        let addButton = UIBarButtonItem(image: UIImage(systemName: "plus"), style: .plain, target: self, action: #selector(addButtonPressed))
        navigationItem.rightBarButtonItem = addButton
    }

    private func setupCollectionView() {
        view.addSubview(habitCollectionView)
        habitCollectionView.backgroundColor = .systemGray6
        let safeArea = view.safeAreaLayoutGuide
        
        NSLayoutConstraint.activate([
            habitCollectionView.topAnchor.constraint(equalTo: safeArea.topAnchor),
            habitCollectionView.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor),
            habitCollectionView.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor),
            habitCollectionView.bottomAnchor.constraint(equalTo: safeArea.bottomAnchor)
        ])
    }
    
    @objc private func addButtonPressed(_ sender: UIBarButtonItem) {
        let habitViewController = HabitViewController()
        let navigationController = UINavigationController(rootViewController: habitViewController)
        navigationController.modalPresentationStyle = .fullScreen
        navigationController.modalTransitionStyle = .coverVertical
        present(navigationController, animated: true)
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
}

extension HabitsViewController: UICollectionViewDataSource {
    
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return Sections.allCases.count
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        guard let sectionType = Sections(rawValue: section) else { return 0}
        
        switch sectionType {
        case .progress:
            return 1
        case .habits:
            return HabitsStore.shared.habits.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        guard let sectionType = Sections(rawValue: indexPath.section) else { return UICollectionViewCell() }
        
        switch sectionType {
        case .progress:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ProgressCell", for: indexPath) as! ProgressCollectionViewCell
            cell.configure(progress: HabitsStore.shared.todayProgress * 100)
            
            return cell
            
        case .habits:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "HabitCell", for: indexPath) as! HabitCollectionViewCell
            let habit = HabitsStore.shared.habits[indexPath.row]
            cell.delegate = self
            cell.configure(
                name: habit.name,
                time: habit.dateString,
                score: TextConstants.score + String(habit.trackDates.count),
                isTaken: habit.isAlreadyTakenToday,
                color: habit.color,
                habit: habit
            )
            
            return cell
        }
    }
}

extension HabitsViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
    
        guard let sectionType = Sections(rawValue: indexPath.section) else { return .zero }
        
        let width = collectionView.bounds.width - 32
        
        switch sectionType {
        case .progress:
            return CGSize(width: width, height: 70)
        case .habits:
            return CGSize(width: width, height: 130)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        
        guard let sectiontType = Sections(rawValue: section) else { return .zero }
        
        switch sectiontType {
        case .progress:
            return UIEdgeInsets(top: 16, left: 16, bottom: 0, right: 16)
        case .habits:
            return UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        12
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        12
    }
}

extension HabitsViewController: HabitCellDelegate {
    
    func didTapCheckButton(for habit: Habit) {
        
        guard !habit.isAlreadyTakenToday else { return }
        HabitsStore.shared.track(habit)
        refreshData()
        let progressIndexPath = IndexPath(item: 0, section: 0)
        habitCollectionView.reloadItems(at: [progressIndexPath])
        
        if let habitIndex = HabitsStore.shared.habits.firstIndex(where: { $0 === habit }) {
            let habitIndexPath = IndexPath(item: habitIndex, section: 1)
            habitCollectionView.reloadItems(at: [habitIndexPath])
        }
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        guard let sectionType = Sections(rawValue: indexPath.section) else { return }
        
        switch sectionType {
        case .progress:
            break
        case .habits:
            let habit = HabitsStore.shared.habits[indexPath.row]
            let detailsViewController = HabitDetailsViewController()
            detailsViewController.habit = habit
            
            navigationController?.pushViewController(detailsViewController, animated: true)
        }
    }
}
