//
//  HabitViewController.swift
//  MyHabits
//
//  Created by Никита Морозов on 16.05.2026.
//

import UIKit

protocol HabitViewControllerDelegate: AnyObject {
    func didUpdateHabit(_ habit: Habit)
    func didDeleteHabit(_ habit: Habit)
}

class HabitViewController: UIViewController {
    weak var delegate: HabitViewControllerDelegate?
    var habitToEdit: Habit?
    
    private let habitNameLabel: UILabel = {
        let label = UILabel()
        label.text = TextConstants.habitName
        label.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        
        return label
    }()
    
    private let habitNameTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = TextConstants.habitNamePlaceholder
        textField.font = UIFont.systemFont(ofSize: 17, weight: .regular)
        textField.textColor = .systemBlue
        textField.translatesAutoresizingMaskIntoConstraints = false
        
        return textField
    }()
    
    private let habitColorLabel: UILabel = {
        let label = UILabel()
        label.text = TextConstants.habitColorTitle
        label.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        
        return label
    }()
    
    private let habitColorPickerButton: UIButton = {
        let button = UIButton()
        button.backgroundColor = .random
        button.layer.cornerRadius = 15
        button.translatesAutoresizingMaskIntoConstraints = false
        
        return button
    }()
    
    private let habitTimeTitleLabel: UILabel = {
        let label = UILabel()
        label.text = TextConstants.habitTimeTitle
        label.font = UIFont.systemFont(ofSize: 13, weight: .semibold)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        
        return label
    }()
    
    private let habitTimeLabel: UILabel = {
        let label = UILabel()
        label.text = TextConstants.habitPreTime
        label.font = UIFont.systemFont(ofSize: 17, weight: .regular)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        
        return label
    }()
    
    private let habitTimePicker: UIDatePicker = {
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .time
        datePicker.preferredDatePickerStyle = .wheels
        datePicker.translatesAutoresizingMaskIntoConstraints = false
        
        return datePicker
    }()
    
    private let habitRemoveButton: UIButton = {
        let button = UIButton()
        button.setTitle(TextConstants.deleteHabit, for: .normal)
        button.setTitleColor(.systemRed, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.isHidden = true
        
        return button
    }()
    
    private let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        
        return scrollView
    }()
    
    private let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        
        return view
    }()
    
    var currentHabitNameInputed: String = ""
    var currentHabitTimeSelected: String = ""
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupNavigationBar()
        setupUI()
        setupConstraints()
        setupTargets()
        setupHideKeyboardOnTap()
        
        if let habit = habitToEdit {
            fillFieldsWithHabit(habit)
        }
    }
    
    private func fillFieldsWithHabit(_ habit: Habit) {
        habitNameTextField.text = habit.name
        currentHabitNameInputed = habit.name
        
        habitColorPickerButton.backgroundColor = habit.color
        
        habitTimePicker.date = habit.date
        formatTime()
        updateHabitTimeLabel()
        
        habitRemoveButton.isHidden = false
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        setupKeyboardObservers()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        removeKeyboardObservers()
    }
    
    private func setupNavigationBar() {
        navigationItem.title = TextConstants.create
        navigationController?.navigationBar.tintColor = UIColor(named: "Violet")
        let cancelButton = UIBarButtonItem(
            title: TextConstants.cancel,
            style: .plain,
            target: self,
            action: #selector(cancelButtonPressed)
        )
        
        navigationItem.leftBarButtonItem = cancelButton
        let saveButton = UIBarButtonItem(
            title: TextConstants.save,
            style: .plain,
            target: self,
            action: #selector(saveButtonPressed)
        )
        navigationItem.rightBarButtonItem = saveButton
    }
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(habitNameLabel)
        contentView.addSubview(habitNameTextField)
        contentView.addSubview(habitColorLabel)
        contentView.addSubview(habitColorPickerButton)
        contentView.addSubview(habitTimeTitleLabel)
        contentView.addSubview(habitTimeLabel)
        contentView.addSubview(habitTimePicker)
        contentView.addSubview(habitRemoveButton)
        formatTime()
        updateHabitTimeLabel()
        currentHabitNameInputed = habitNameTextField.text ?? ""
        if habitToEdit == nil {
                habitRemoveButton.isHidden = true
            }
    }
    
    private func setupConstraints() {
        let safeArea = view.safeAreaLayoutGuide
        
        NSLayoutConstraint.activate([
            //scrollView
            scrollView.topAnchor.constraint(equalTo: safeArea.topAnchor, constant: 20),
            scrollView.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 15),
            scrollView.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -15),
            scrollView.bottomAnchor.constraint(equalTo: safeArea.bottomAnchor, constant: -20),
            
            //contentView
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            contentView.heightAnchor.constraint(greaterThanOrEqualTo: scrollView.heightAnchor),

            //habitNameLabel
            habitNameLabel.topAnchor.constraint(equalTo: contentView.topAnchor),
            habitNameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            habitNameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            habitNameLabel.heightAnchor.constraint(equalToConstant: 20),
            
            //habitNameTextField
            habitNameTextField.topAnchor.constraint(equalTo: habitNameLabel.bottomAnchor, constant: 5),
            habitNameTextField.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            habitNameTextField.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            habitNameTextField.heightAnchor.constraint(equalToConstant: 25),
            
            //habitColorLabel
            habitColorLabel.topAnchor.constraint(equalTo: habitNameTextField.bottomAnchor, constant: 15),
            habitColorLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            habitColorLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            habitColorLabel.heightAnchor.constraint(equalToConstant: 20),
            
            //habitColorPickerButton
            habitColorPickerButton.topAnchor.constraint(equalTo: habitColorLabel.bottomAnchor, constant: 5),
            habitColorPickerButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            habitColorPickerButton.heightAnchor.constraint(equalToConstant: 30),
            habitColorPickerButton.widthAnchor.constraint(equalToConstant: 30),
            
            //habitTimeTitleLabel
            habitTimeTitleLabel.topAnchor.constraint(equalTo: habitColorPickerButton.bottomAnchor, constant: 15),
            habitTimeTitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            habitTimeTitleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            habitTimeTitleLabel.heightAnchor.constraint(equalToConstant: 20),
            
            //habitTimeLabel
            habitTimeLabel.topAnchor.constraint(equalTo: habitTimeTitleLabel.bottomAnchor, constant: 5),
            habitTimeLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            habitTimeLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            habitTimeLabel.heightAnchor.constraint(equalToConstant: 25),
            
            //habitTimePicker
            habitTimePicker.topAnchor.constraint(equalTo: habitTimeLabel.bottomAnchor, constant: 20),
            habitTimePicker.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            habitTimePicker.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            habitTimePicker.heightAnchor.constraint(equalToConstant: 200),
            
            //habitRemoveButton
            habitRemoveButton.topAnchor.constraint(equalTo: habitTimePicker.bottomAnchor, constant: 60),
            habitRemoveButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            habitRemoveButton.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            habitRemoveButton.heightAnchor.constraint(equalToConstant: 44)
            
        ])
    }
    
    private func setupTargets() {
        habitNameTextField.addTarget(self, action: #selector(textFieldChanged), for: .editingChanged)
        habitNameTextField.delegate = self
        habitTimePicker.addTarget(self, action: #selector(timePickerChanged), for: .valueChanged)
        habitColorPickerButton.addTarget(self, action: #selector(colorChangePressed), for: .touchUpInside)
        habitRemoveButton.addTarget(self, action: #selector(removeButtonTapped), for: .touchUpInside)
    }
    
    private func setupKeyboardObservers() {
        let notificationCenter = NotificationCenter.default
        
        notificationCenter.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        notificationCenter.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    private func removeKeyboardObservers() {
        let notificationCenter = NotificationCenter.default
        notificationCenter.removeObserver(self)
    }
    
    private func setupHideKeyboardOnTap() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    
    private func formatTime() {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        currentHabitTimeSelected = formatter.string(from: habitTimePicker.date)
    }
    
    private func updateHabitTimeLabel() {
        let text = TextConstants.habitPreTime + currentHabitTimeSelected
        let attributedString = NSMutableAttributedString(string: text)
        let timeRange = (text as NSString).range(of: currentHabitTimeSelected)
        attributedString.addAttribute(.foregroundColor, value: UIColor(named: "Violet") ?? .systemPurple, range: timeRange)
        
        habitTimeLabel.attributedText = attributedString
    }
    
    @objc private func textFieldChanged(_ sender: UITextField) {
        habitNameLabel.textColor = .black
        currentHabitNameInputed = habitNameTextField.text ?? ""
    }
    
    @objc private func cancelButtonPressed(_ sender: UIBarButtonItem) {
        dismiss(animated: true)
    }
    @objc private func saveButtonPressed(_ sender: UIBarButtonItem) {
        if habitNameTextField.text == "" {
            habitNameLabel.textColor = .systemRed
        } else {
            if let existingHabit = habitToEdit {
                existingHabit.name = currentHabitNameInputed
                existingHabit.date = habitTimePicker.date
                existingHabit.color = habitColorPickerButton.backgroundColor ?? .random
            } else {
                let newHabit = Habit(
                    name: currentHabitNameInputed,
                    date: habitTimePicker.date,
                    color: habitColorPickerButton.backgroundColor ?? .random
                )
                HabitsStore.shared.habits.append(newHabit)
            }
            HabitsStore.shared.save()
            NotificationCenter.default.post(name: NSNotification.Name("HabitsDataDidChange"), object: nil)
            if let habit = habitToEdit {
                delegate?.didUpdateHabit(habit)
            }
            dismiss(animated: true)
        }
    }
    
    @objc private func removeButtonTapped(_ sender: UIButton) {
        let remove = UIAlertAction(title: TextConstants.remove, style: .destructive) { [weak self] _ in
            guard let self = self else { return }
            
            if let habitToDelete = self.habitToEdit {
                if let index = HabitsStore.shared.habits.firstIndex(where: { $0 === habitToDelete }) {
                    HabitsStore.shared.habits.remove(at: index)
                    HabitsStore.shared.save()
                    NotificationCenter.default.post(name: NSNotification.Name("HabitsDataDidChange"), object: nil)
                    let mainViewController = HabitsViewController()
                    let navigationController = UINavigationController(rootViewController: mainViewController)
                    self.delegate?.didDeleteHabit(habitToDelete)
                    self.dismiss(animated: true)
                }
            }
        }
        let cancel = UIAlertAction(title: TextConstants.cancel, style: .cancel)
        
        let alert = UIAlertController(title: TextConstants.deleteHabit + "?", message: TextConstants.deleteHabitQuestion + (habitToEdit?.name ?? habitNameLabel.text ?? "") + "?", preferredStyle: .alert)
        alert.addAction(cancel)
        alert.addAction(remove)
        
        self.present(alert, animated: true)
    }
    
    @objc private func colorChangePressed(_ sender: UIButton) {
        let colorPicker = UIColorPickerViewController()
        colorPicker.delegate = self
        colorPicker.selectedColor = habitColorPickerButton.backgroundColor ?? .black
        colorPicker.supportsAlpha = false
        present(colorPicker, animated: true)
    }
    
    @objc private func timePickerChanged(_ sender: UIDatePicker) {
        formatTime()
        updateHabitTimeLabel()
    }
    
    @objc private func keyboardWillShow(_ notification: NSNotification) {
        let keyboardHeight = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue.height
        scrollView.contentInset.bottom = keyboardHeight ?? 0.0
    }
    
    @objc private func keyboardWillHide(_ notification: NSNotification) {
        scrollView.contentInset.bottom = 0.0
    }
    
    @objc private func hideKeyboard() {
        view.endEditing(true)
    }
}

extension HabitViewController: UIColorPickerViewControllerDelegate {
    
    func colorPickerViewControllerDidFinish(_ viewController: UIColorPickerViewController) {
        habitColorPickerButton.backgroundColor = viewController.selectedColor
    }
    
    func colorPickerViewControllerDidSelectColor(_ viewController: UIColorPickerViewController) {
        habitColorPickerButton.backgroundColor = viewController.selectedColor
    }
}
extension HabitViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
