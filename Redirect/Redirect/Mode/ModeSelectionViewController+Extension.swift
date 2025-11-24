//
//  ModeSelectionViewController+Extension.swift
//  Redirect
//
//  Created by Zhao on 2025/11/22.
//

import UIKit

extension ModeSelectionViewController {
    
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
        configureModeButtons()
    }
    
    func configureTitleLabel() {
        titleLabelView = UILabel()
        titleLabelView.text = "Select Game Mode"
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
        scrollView.showsVerticalScrollIndicator = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        
        contentView = UIView()
        contentView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: retreatButton.bottomAnchor, constant: 30),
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
    
    func configureModeButtons() {
        let modes: [(GameMode, UIColor)] = [
            (.endless, UIColor(red: 0.2, green: 0.5, blue: 0.8, alpha: 0.9)),
            (.timeAttack(duration: 60), UIColor(red: 0.9, green: 0.5, blue: 0.2, alpha: 0.9)),
            (.timeAttack(duration: 90), UIColor(red: 0.8, green: 0.3, blue: 0.5, alpha: 0.9)),
            (.timeAttack(duration: 120), UIColor(red: 0.5, green: 0.3, blue: 0.8, alpha: 0.9))
        ]
        
        var previousView: UIView?
        
        for (index, mode) in modes.enumerated() {
            let modeCard = createModeCard(mode: mode.0, color: mode.1, tag: index)
            contentView.addSubview(modeCard)
            
            NSLayoutConstraint.activate([
                modeCard.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 30),
                modeCard.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -30),
                modeCard.heightAnchor.constraint(equalToConstant: 140)
            ])
            
            if let previous = previousView {
                modeCard.topAnchor.constraint(equalTo: previous.bottomAnchor, constant: 20).isActive = true
            } else {
                modeCard.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20).isActive = true
            }
            
            previousView = modeCard
        }
        
        if let lastView = previousView {
            lastView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20).isActive = true
        }
    }
    
    func createModeCard(mode: GameMode, color: UIColor, tag: Int) -> UIView {
        let card = UIView()
        card.backgroundColor = color
        card.layer.cornerRadius = 16
        card.layer.shadowColor = UIColor.black.cgColor
        card.layer.shadowOffset = CGSize(width: 0, height: 4)
        card.layer.shadowOpacity = 0.6
        card.layer.shadowRadius = 8
        card.translatesAutoresizingMaskIntoConstraints = false
        card.tag = tag
        
        let titleLabel = UILabel()
        titleLabel.text = mode.displayName
        titleLabel.font = UIFont.boldSystemFont(ofSize: 28)
        titleLabel.textColor = .white
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(titleLabel)
        
        let descLabel = UILabel()
        descLabel.text = mode.description
        descLabel.font = UIFont.systemFont(ofSize: 16)
        descLabel.textColor = UIColor.white.withAlphaComponent(0.9)
        descLabel.numberOfLines = 0
        descLabel.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(descLabel)
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: card.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -20),
            
            descLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            descLabel.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 20),
            descLabel.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -20)
        ])
        
        if case .timeAttack(let duration) = mode {
            let topScore = TimeAttackRecordManager.shared.getTopScore(for: duration)
            if topScore > 0 {
                let bestLabel = UILabel()
                bestLabel.text = "🏆 Best: \(topScore)"
                bestLabel.font = UIFont.boldSystemFont(ofSize: 18)
                bestLabel.textColor = UIColor(red: 1.0, green: 0.8, blue: 0.2, alpha: 1.0)
                bestLabel.translatesAutoresizingMaskIntoConstraints = false
                card.addSubview(bestLabel)
                
                NSLayoutConstraint.activate([
                    bestLabel.topAnchor.constraint(equalTo: descLabel.bottomAnchor, constant: 10),
                    bestLabel.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 20)
                ])
            }
        }
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(modeCardTapped(_:)))
        card.addGestureRecognizer(tapGesture)
        
        return card
    }
    
    @objc func modeCardTapped(_ gesture: UITapGestureRecognizer) {
        guard let card = gesture.view else { return }
        
        UIView.animate(withDuration: 0.1, animations: {
            card.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                card.transform = .identity
            }
        }
        
        let mode: GameMode
        switch card.tag {
        case 0:
            mode = .endless
        case 1:
            mode = .timeAttack(duration: 60)
        case 2:
            mode = .timeAttack(duration: 90)
        case 3:
            mode = .timeAttack(duration: 120)
        default:
            return
        }
        
        navigateToGame(with: mode)
    }
    
    @objc func retreatButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    func navigateToGame(with mode: GameMode) {
        let gameVC = GameViewController()
        gameVC.gameMode = mode
        navigationController?.pushViewController(gameVC, animated: true)
    }
}

