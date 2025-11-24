//
//  InstructionsViewController+Extension.swift
//  Redirect
//
//  Created by Zhao on 2025/11/22.
//

import UIKit

extension InstructionsViewController {
    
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
        configureScrollView()
        configureContent()
    }
    
    func configureTitleLabel() {
        titleLabelView = UILabel()
        titleLabelView.text = "How to Play"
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
    
    func configureScrollView() {
        scrollView = UIScrollView()
        scrollView.showsVerticalScrollIndicator = true
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        
        contentView = UIView()
        contentView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: retreatButton.bottomAnchor, constant: 20),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
    }
    
    func configureContent() {
        let instructions = [
            InstructionSection(title: "Target", content: "Catch falling mahjong tiles to score points while avoiding negative obstacles!"),
            InstructionSection(title: "Controls", content: "Drag your finger left and right to move the paddle and catch falling tiles."),
            InstructionSection(title: "Mahjong Tiles", content: "Each tile is worth 1-9 points. Catch them to earn their value!"),
            InstructionSection(title: "Negative Obstacles", content: "Red obstacles (-1 to -10) will deduct points. Try to avoid them!"),
            InstructionSection(title: "Game Modes", content: "• Endless Mode: Play until you quit\n• Time Attack: Score as much as possible in 60/90/120 seconds\n• Speed increases every 15 seconds in Time Attack!")
        ]
        
        var previousView: UIView = contentView
        var isFirst = true
        
        for instruction in instructions {
            let sectionView = createInstructionSection(instruction)
            contentView.addSubview(sectionView)
            
            NSLayoutConstraint.activate([
                sectionView.topAnchor.constraint(equalTo: isFirst ? contentView.topAnchor : previousView.bottomAnchor, constant: isFirst ? 20 : 16),
                sectionView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
                sectionView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20)
            ])
            
            previousView = sectionView
            isFirst = false
        }
        
        NSLayoutConstraint.activate([
            previousView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
    }
    
    func createInstructionSection(_ section: InstructionSection) -> UIView {
        let containerView = UIView()
        containerView.backgroundColor = UIColor.white.withAlphaComponent(0.15)
        containerView.layer.cornerRadius = 12
        containerView.layer.borderWidth = 1
        containerView.layer.borderColor = UIColor.white.withAlphaComponent(0.3).cgColor
        containerView.translatesAutoresizingMaskIntoConstraints = false
        
        let titleLabel = UILabel()
        titleLabel.text = section.title
        titleLabel.font = UIFont.boldSystemFont(ofSize: 22)
        titleLabel.textColor = UIColor(red: 1.0, green: 0.8, blue: 0.2, alpha: 1.0)
        titleLabel.numberOfLines = 0
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(titleLabel)
        
        let contentLabel = UILabel()
        contentLabel.text = section.content
        contentLabel.font = UIFont.systemFont(ofSize: 16)
        contentLabel.textColor = .white
        contentLabel.numberOfLines = 0
        contentLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(contentLabel)
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            
            contentLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            contentLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 16),
            contentLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            contentLabel.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -16)
        ])
        
        return containerView
    }
    
    @objc func retreatButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
}

struct InstructionSection {
    let title: String
    let content: String
}

