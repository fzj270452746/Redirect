//
//  RecordsViewController.swift
//  Redirect
//
//  Created by Zhao on 2025/11/22.
//

import UIKit

class RecordsViewController: UIViewController {
    
    var backdropImageView: UIImageView!
    var overlayDimmer: UIView!
    var titleLabelView: UILabel!
    var retreatButton: UIButton!
    var modeSegmentControl: UISegmentedControl!
    var tableView: UITableView!
    var emptyMessageLabel: UILabel!
    var clearButton: UIButton!
    
    var gameRecords: [GameRecordEntry] = []
    var timeAttackRecords: [TimeAttackRecord] = []
    var currentMode: RecordViewMode = .endless
    var currentTimeAttackDuration: Int = 60
    
    enum RecordViewMode {
        case endless
        case timeAttack
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureBackdrop()
        configureComponents()
        loadRecords()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        loadRecords()
    }
    
    func loadRecords() {
        switch currentMode {
        case .endless:
            gameRecords = GameRecordManager.shared.fetchRecords()
            timeAttackRecords = []
        case .timeAttack:
            gameRecords = []
            timeAttackRecords = TimeAttackRecordManager.shared.fetchRecords(for: currentTimeAttackDuration)
        }
        tableView.reloadData()
        updateEmptyMessage()
    }
    
    func updateEmptyMessage() {
        let isEmpty = (currentMode == .endless) ? gameRecords.isEmpty : timeAttackRecords.isEmpty
        emptyMessageLabel.isHidden = !isEmpty
        clearButton.isHidden = isEmpty
    }
}

