//
//  RecordsViewController+Extension.swift
//  Redirect
//
//  Created by Zhao on 2025/11/22.
//

import UIKit

extension RecordsViewController {
    
    func configureBackdrop() {
        backdropImageView = UIImageView()
        backdropImageView.image = UIImage(named: "backRedirect")
        backdropImageView.contentMode = .scaleAspectFill
        backdropImageView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backdropImageView)
        
        overlayDimmer = UIView()
        overlayDimmer.backgroundColor = UIColor.black.withAlphaComponent(0.3)
        overlayDimmer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(overlayDimmer)
        
        NSLayoutConstraint.activate([
            backdropImageView.topAnchor.constraint(equalTo: view.topAnchor),
            backdropImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backdropImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backdropImageView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            overlayDimmer.topAnchor.constraint(equalTo: view.topAnchor),
            overlayDimmer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            overlayDimmer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            overlayDimmer.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    func configureComponents() {
        configureTitleLabel()
        configureRetreatButton()
        configureModeSegmentControl()
        configureClearButton()
        configureTableView()
        configureEmptyMessage()
    }
    
    func configureTitleLabel() {
        titleLabelView = UILabel()
        titleLabelView.text = "Game Records"
        titleLabelView.font = UIFont.boldSystemFont(ofSize: 36)
        titleLabelView.textColor = .white
        titleLabelView.textAlignment = .center
        titleLabelView.translatesAutoresizingMaskIntoConstraints = false
        titleLabelView.layer.shadowColor = UIColor.black.cgColor
        titleLabelView.layer.shadowOffset = CGSize(width: 0, height: 2)
        titleLabelView.layer.shadowOpacity = 0.8
        titleLabelView.layer.shadowRadius = 4
        view.addSubview(titleLabelView)
        
        NSLayoutConstraint.activate([
            titleLabelView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            titleLabelView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabelView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }
    
    func configureRetreatButton() {
        retreatButton = UIButton(type: .system)
        retreatButton.setTitle("← Back", for: .normal)
        retreatButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 20)
        retreatButton.setTitleColor(.white, for: .normal)
        retreatButton.backgroundColor = UIColor(red: 0.8, green: 0.3, blue: 0.3, alpha: 0.85)
        retreatButton.layer.cornerRadius = 12
        retreatButton.layer.shadowColor = UIColor.black.cgColor
        retreatButton.layer.shadowOffset = CGSize(width: 0, height: 2)
        retreatButton.layer.shadowOpacity = 0.6
        retreatButton.layer.shadowRadius = 4
        retreatButton.addTarget(self, action: #selector(retreatButtonTapped), for: .touchUpInside)
        retreatButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(retreatButton)
        
        NSLayoutConstraint.activate([
            retreatButton.topAnchor.constraint(equalTo: titleLabelView.bottomAnchor, constant: 20),
            retreatButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            retreatButton.widthAnchor.constraint(equalToConstant: 100),
            retreatButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }
    
    func configureModeSegmentControl() {
        modeSegmentControl = UISegmentedControl(items: ["Endless", "60s", "90s", "120s"])
        modeSegmentControl.selectedSegmentIndex = 0
        modeSegmentControl.backgroundColor = UIColor.white.withAlphaComponent(0.2)
        modeSegmentControl.selectedSegmentTintColor = UIColor(red: 0.2, green: 0.5, blue: 0.8, alpha: 0.9)
        modeSegmentControl.setTitleTextAttributes([.foregroundColor: UIColor.white], for: .normal)
        modeSegmentControl.setTitleTextAttributes([.foregroundColor: UIColor.white], for: .selected)
        modeSegmentControl.addTarget(self, action: #selector(modeChanged(_:)), for: .valueChanged)
        modeSegmentControl.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(modeSegmentControl)
        
        NSLayoutConstraint.activate([
            modeSegmentControl.topAnchor.constraint(equalTo: retreatButton.bottomAnchor, constant: 20),
            modeSegmentControl.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            modeSegmentControl.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            modeSegmentControl.heightAnchor.constraint(equalToConstant: 32)
        ])
    }
    
    func configureClearButton() {
        clearButton = UIButton(type: .system)
        clearButton.setTitle("Clear All", for: .normal)
        clearButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        clearButton.setTitleColor(.white, for: .normal)
        clearButton.backgroundColor = UIColor(red: 0.9, green: 0.4, blue: 0.2, alpha: 0.85)
        clearButton.layer.cornerRadius = 12
        clearButton.layer.shadowColor = UIColor.black.cgColor
        clearButton.layer.shadowOffset = CGSize(width: 0, height: 2)
        clearButton.layer.shadowOpacity = 0.6
        clearButton.layer.shadowRadius = 4
        clearButton.addTarget(self, action: #selector(clearAllTapped), for: .touchUpInside)
        clearButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(clearButton)
        
        NSLayoutConstraint.activate([
            clearButton.topAnchor.constraint(equalTo: modeSegmentControl.bottomAnchor, constant: 12),
            clearButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            clearButton.widthAnchor.constraint(equalToConstant: 110),
            clearButton.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    func configureTableView() {
        tableView = UITableView(frame: .zero, style: .plain)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.register(RecordTableCell.self, forCellReuseIdentifier: "RecordCell")
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: clearButton.bottomAnchor, constant: 12),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20)
        ])
    }
    
    func configureEmptyMessage() {
        emptyMessageLabel = UILabel()
        emptyMessageLabel.text = "No game records yet.\nPlay a game to create your first record!"
        emptyMessageLabel.font = UIFont.systemFont(ofSize: 20, weight: .medium)
        emptyMessageLabel.textColor = .white
        emptyMessageLabel.textAlignment = .center
        emptyMessageLabel.numberOfLines = 0
        emptyMessageLabel.translatesAutoresizingMaskIntoConstraints = false
        emptyMessageLabel.layer.shadowColor = UIColor.black.cgColor
        emptyMessageLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        emptyMessageLabel.layer.shadowOpacity = 0.8
        emptyMessageLabel.layer.shadowRadius = 4
        view.addSubview(emptyMessageLabel)
        
        NSLayoutConstraint.activate([
            emptyMessageLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyMessageLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            emptyMessageLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            emptyMessageLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40)
        ])
    }
    
    @objc func retreatButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    @objc func modeChanged(_ sender: UISegmentedControl) {
        switch sender.selectedSegmentIndex {
        case 0:
            currentMode = .endless
        case 1:
            currentMode = .timeAttack
            currentTimeAttackDuration = 60
        case 2:
            currentMode = .timeAttack
            currentTimeAttackDuration = 90
        case 3:
            currentMode = .timeAttack
            currentTimeAttackDuration = 120
        default:
            break
        }
        loadRecords()
    }
    
    @objc func clearAllTapped() {
        let modeText = currentMode == .endless ? "Endless Mode" : "Time Attack \(currentTimeAttackDuration)s"
        let alert = UIAlertController(title: "Clear All Records", message: "Are you sure you want to delete all \(modeText) records? This action cannot be undone.", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        
        alert.addAction(UIAlertAction(title: "Delete All", style: .destructive, handler: { [weak self] _ in
            guard let self = self else { return }
            switch self.currentMode {
            case .endless:
                GameRecordManager.shared.clearAllRecords()
            case .timeAttack:
                TimeAttackRecordManager.shared.clearAllRecords(for: self.currentTimeAttackDuration)
            }
            self.loadRecords()
        }))
        
        present(alert, animated: true, completion: nil)
    }
}

extension RecordsViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return currentMode == .endless ? gameRecords.count : timeAttackRecords.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "RecordCell", for: indexPath) as? RecordTableCell else {
            return UITableViewCell()
        }
        
        if currentMode == .endless {
            let record = gameRecords[indexPath.row]
            cell.configure(with: record, rank: indexPath.row + 1)
        } else {
            let record = timeAttackRecords[indexPath.row]
            cell.configureTimeAttack(with: record, rank: indexPath.row + 1)
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            switch currentMode {
            case .endless:
                GameRecordManager.shared.removeRecord(at: indexPath.row)
            case .timeAttack:
                TimeAttackRecordManager.shared.removeRecord(at: indexPath.row, duration: currentTimeAttackDuration)
            }
            loadRecords()
        }
    }
    
    func tableView(_ tableView: UITableView, titleForDeleteConfirmationButtonForRowAt indexPath: IndexPath) -> String? {
        return "Delete"
    }
}

