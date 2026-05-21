//
//  HabitDetailsViewController.swift
//  MyHabits
//
//  Created by Никита Морозов on 21.05.2026.
//

import UIKit

class HabitDetailsViewController: UIViewController {

    var habit: Habit?
    
    private let activityTableView = {
        let table = UITableView()
        table.register(UITableViewCell.self, forCellReuseIdentifier: "HabitActivityCell")
        table.translatesAutoresizingMaskIntoConstraints = false
        
        return table
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupNavigationBar()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        navigationController?.navigationBar.setNeedsLayout()
        navigationController?.navigationBar.layoutIfNeeded()
    }
    private func setupUI() {
        view.backgroundColor = .systemBackground
        view.addSubview(activityTableView)
        activityTableView.dataSource = self
        activityTableView.delegate = self
        activityTableView.backgroundColor = .systemGray6
        
        NSLayoutConstraint.activate([
            activityTableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            activityTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            activityTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            activityTableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func setupNavigationBar() {
        title = habit?.name
        navigationController?.navigationBar.tintColor = .violet
        navigationController?.navigationBar.prefersLargeTitles = false
        let editButton = UIBarButtonItem(title: TextConstants.edit, style: .plain, target: self, action: #selector(editButtonTapped))
        navigationItem.rightBarButtonItem = editButton
    }
    
    @objc private func editButtonTapped(_ sender: UIBarButtonItem) {
        let editViewController = HabitViewController()
        editViewController.habitToEdit = habit
        editViewController.delegate = self
        let navigationController = UINavigationController(rootViewController: editViewController)
        navigationController.modalPresentationStyle = .fullScreen
        navigationController.modalTransitionStyle = .coverVertical
        present(navigationController, animated: true)
    }
    
    private func updateUI() {
            title = habit?.name
            activityTableView.reloadData()
        }
}

extension HabitDetailsViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        HabitsStore.shared.dates.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = activityTableView.dequeueReusableCell(withIdentifier: "HabitActivityCell", for: indexPath)
        let date = HabitsStore.shared.dates[indexPath.row]
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        formatter.doesRelativeDateFormatting = true
        let dateString = formatter.string(from: date)
        cell.textLabel?.text = dateString
        
        if let habit = habit, HabitsStore.shared.habit(habit, isTrackedIn: date) {
            cell.accessoryType = .checkmark
        } else {
            cell.accessoryType = .none
        }
        
        return cell
    }
}

extension HabitDetailsViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
    }
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        TextConstants.activity
    }
}

extension HabitDetailsViewController: HabitViewControllerDelegate {
    
    func didUpdateHabit(_ habit: Habit) {
        self.habit = habit
        updateUI()
    }
    
    func didDeleteHabit(_ habit: Habit) {
        navigationController?.popViewController(animated: true)
    }
}
