//
//  RecordTableCell.swift
//  Redirect
//
//  Created by Zhao on 2025/11/22.
//

import UIKit

class RecordTableCell: UITableViewCell {
    
    var containerView: UIView!
    var rankLabel: UILabel!
    var scoreLabel: UILabel!
    var dateLabel: UILabel!
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureCell() {
        backgroundColor = .clear
        selectionStyle = .none
        
        containerView = UIView()
        containerView.backgroundColor = UIColor.white.withAlphaComponent(0.2)
        containerView.layer.cornerRadius = 12
        containerView.layer.borderWidth = 1
        containerView.layer.borderColor = UIColor.white.withAlphaComponent(0.3).cgColor
        containerView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(containerView)
        
        rankLabel = UILabel()
        rankLabel.font = UIFont.boldSystemFont(ofSize: 24)
        rankLabel.textColor = .white
        rankLabel.textAlignment = .center
        rankLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(rankLabel)
        
        scoreLabel = UILabel()
        scoreLabel.font = UIFont.boldSystemFont(ofSize: 28)
        scoreLabel.textColor = UIColor(red: 1.0, green: 0.8, blue: 0.2, alpha: 1.0)
        scoreLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(scoreLabel)
        
        dateLabel = UILabel()
        dateLabel.font = UIFont.systemFont(ofSize: 14)
        dateLabel.textColor = UIColor.white.withAlphaComponent(0.8)
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(dateLabel)
        
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 6),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 6),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -6),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -6),
            
            rankLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            rankLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            rankLabel.widthAnchor.constraint(equalToConstant: 50),
            
            scoreLabel.leadingAnchor.constraint(equalTo: rankLabel.trailingAnchor, constant: 16),
            scoreLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor, constant: -8),
            
            dateLabel.leadingAnchor.constraint(equalTo: rankLabel.trailingAnchor, constant: 16),
            dateLabel.topAnchor.constraint(equalTo: scoreLabel.bottomAnchor, constant: 4)
        ])
    }
    
    func configure(with record: GameRecordEntry, rank: Int) {
        rankLabel.text = "#\(rank)"
        scoreLabel.text = "Score: \(record.score)"
        dateLabel.text = record.formattedDate
        
        if rank <= 3 {
            rankLabel.textColor = UIColor(red: 1.0, green: 0.8, blue: 0.2, alpha: 1.0)
        } else {
            rankLabel.textColor = .white
        }
    }
    
    func configureTimeAttack(with record: TimeAttackRecord, rank: Int) {
        rankLabel.text = "#\(rank)"
        scoreLabel.text = "Score: \(record.score)"
        dateLabel.text = record.formattedDate
        
        if rank <= 3 {
            rankLabel.textColor = UIColor(red: 1.0, green: 0.8, blue: 0.2, alpha: 1.0)
        } else {
            rankLabel.textColor = .white
        }
    }
}

