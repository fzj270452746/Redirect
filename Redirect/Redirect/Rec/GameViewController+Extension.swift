//
//  GameViewController+Extension.swift
//  Redirect
//
//  Created by Zhao on 2025/11/22.
//

import UIKit

extension GameViewController {
    
    func configureMahjongTiles() {
        allMahjongTiles = [
            redireA1, redireA2, redireA3, redireA4, redireA5, redireA6, redireA7, redireA8, redireA9,
            redireE1, redireE2, redireE3, redireE4, redireE5, redireE6, redireE7, redireE8, redireE9,
            redireF1, redireF2, redireF3, redireF4, redireF5, redireF6, redireF7, redireF8, redireF9
        ]
    }
    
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
    
    func configureGameComponents() {
        configureScoreLabel()
        configureTimerLabel()
        configureRetreatButton()
        configureGameContainer()
        configurePaddle()
    }
    
    func configureScoreLabel() {
        scoreLabelView = UILabel()
        scoreLabelView.text = "Score: 0"
        scoreLabelView.font = UIFont.boldSystemFont(ofSize: 18)
        scoreLabelView.textColor = .white
        scoreLabelView.textAlignment = .center
        scoreLabelView.translatesAutoresizingMaskIntoConstraints = false
        scoreLabelView.layer.shadowColor = UIColor.black.cgColor
        scoreLabelView.layer.shadowOffset = CGSize(width: 0, height: 2)
        scoreLabelView.layer.shadowOpacity = 0.8
        scoreLabelView.layer.shadowRadius = 4
        view.addSubview(scoreLabelView)
        
        NSLayoutConstraint.activate([
            scoreLabelView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 15),
            scoreLabelView.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }
    
    func configureTimerLabel() {
        timerLabelView = UILabel()
        timerLabelView.font = UIFont.boldSystemFont(ofSize: 16)
        timerLabelView.textColor = .white
        timerLabelView.textAlignment = .center
        timerLabelView.translatesAutoresizingMaskIntoConstraints = false
        timerLabelView.layer.shadowColor = UIColor.black.cgColor
        timerLabelView.layer.shadowOffset = CGSize(width: 0, height: 2)
        timerLabelView.layer.shadowOpacity = 0.8
        timerLabelView.layer.shadowRadius = 4
        view.addSubview(timerLabelView)
        
        switch gameMode {
        case .endless:
            timerLabelView.isHidden = true
        case .timeAttack(let duration):
            timerLabelView.text = "Time: \(duration)s"
            timerLabelView.isHidden = false
        }
        
        NSLayoutConstraint.activate([
            timerLabelView.topAnchor.constraint(equalTo: scoreLabelView.bottomAnchor, constant: 8),
            timerLabelView.centerXAnchor.constraint(equalTo: view.centerXAnchor)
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
            retreatButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            retreatButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            retreatButton.widthAnchor.constraint(equalToConstant: 100),
            retreatButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }
    
    func configureGameContainer() {
        gameContainerView = UIView()
        gameContainerView.backgroundColor = .clear
        gameContainerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(gameContainerView)
        
        NSLayoutConstraint.activate([
            gameContainerView.topAnchor.constraint(equalTo: scoreLabelView.bottomAnchor, constant: 20),
            gameContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            gameContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            gameContainerView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    func configurePaddle() {
        paddleView = UIView()
        paddleView.backgroundColor = UIColor(red: 0.2, green: 0.8, blue: 0.5, alpha: 0.95)
        paddleView.layer.cornerRadius = 8
        paddleView.layer.shadowColor = UIColor.black.cgColor
        paddleView.layer.shadowOffset = CGSize(width: 0, height: 2)
        paddleView.layer.shadowOpacity = 0.7
        paddleView.layer.shadowRadius = 6
        paddleView.translatesAutoresizingMaskIntoConstraints = false
        gameContainerView.addSubview(paddleView)
        
        paddleBottomConstraint = paddleView.bottomAnchor.constraint(equalTo: gameContainerView.bottomAnchor, constant: -40)
        paddleWidthConstraint = paddleView.widthAnchor.constraint(equalToConstant: 110)
        paddleHeightConstraint = paddleView.heightAnchor.constraint(equalToConstant: 16)
        paddleLeadingConstraint = paddleView.leadingAnchor.constraint(equalTo: gameContainerView.leadingAnchor, constant: 0)
        
        NSLayoutConstraint.activate([
            paddleBottomConstraint,
            paddleWidthConstraint,
            paddleHeightConstraint,
            paddleLeadingConstraint
        ])
    }
    
    func positionPaddleInitially() {
        view.layoutIfNeeded()
        
        let containerWidth = gameContainerView.bounds.width
        let paddleWidth: CGFloat = 110
        let centerPosition = (containerWidth - paddleWidth) / 2
        
        paddleLeadingConstraint.constant = centerPosition
    }
    
    
    func configureGestures() {
        let panGesture = UIPanGestureRecognizer(target: self, action: #selector(handlePanGesture(_:)))
        panGesture.maximumNumberOfTouches = 1
        view.addGestureRecognizer(panGesture)
    }
    
    @objc func handlePanGesture(_ gesture: UIPanGestureRecognizer) {
        guard isGameActive else { return }
        
        let location = gesture.location(in: gameContainerView)
        
        let paddleWidth: CGFloat = 110
        let minX: CGFloat = 0
        let maxX = gameContainerView.bounds.width - paddleWidth
        
        let targetX = location.x - paddleWidth / 2
        let clampedX = min(max(targetX, minX), maxX)
        
        paddleLeadingConstraint.constant = clampedX
    }
    
    @objc func retreatButtonTapped() {
        haltGame()
        
        let alert = UIAlertController(title: "Game Over", message: "Your final score: \(currentScore)\n\nDo you want to save this record?", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Save", style: .default, handler: { [weak self] _ in
            guard let self = self else { return }
            GameRecordManager.shared.saveRecord(score: self.currentScore)
            self.navigationController?.popViewController(animated: true)
        }))
        
        alert.addAction(UIAlertAction(title: "Discard", style: .destructive, handler: { [weak self] _ in
            self?.navigationController?.popViewController(animated: true)
        }))
        
        present(alert, animated: true, completion: nil)
    }
    
    func commenceGame() {
        isGameActive = true
        currentScore = 0
        speedMultiplier = 1.0
        currentSpeedLevel = 1
        updateScoreDisplay()
        
        positionPaddleInitially()
        
        lastTileSpawnTime = CACurrentMediaTime()
        gameStartTime = CACurrentMediaTime()
        
        switch gameMode {
        case .endless:
            remainingTime = 0
        case .timeAttack(let duration):
            gameDuration = duration
            remainingTime = duration
        }
        
        displayLink = CADisplayLink(target: self, selector: #selector(gameLoop))
        displayLink?.add(to: .main, forMode: .common)
    }
    
    func haltGame() {
        isGameActive = false
        displayLink?.invalidate()
        displayLink = nil
    }
    
    @objc func gameLoop() {
        guard isGameActive else { return }
        
        updateTimer()
        updateFallingTiles()
        checkPaddleCollisions()
        spawnTilesIfNeeded()
        updateDifficulty()
    }
    
    func updateTimer() {
        switch gameMode {
        case .endless:
            return
        case .timeAttack:
            let elapsed = CACurrentMediaTime() - gameStartTime
            remainingTime = gameDuration - Int(elapsed)
            
            if remainingTime <= 0 {
                remainingTime = 0
                timerLabelView.text = "Time: 0s"
                timerLabelView.textColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 1.0)
                endTimeAttackGame()
            } else {
                timerLabelView.text = "Time: \(remainingTime)s"
                
                if remainingTime <= 10 {
                    timerLabelView.textColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 1.0)
                } else if remainingTime <= 30 {
                    timerLabelView.textColor = UIColor(red: 1.0, green: 0.8, blue: 0.2, alpha: 1.0)
                } else {
                    timerLabelView.textColor = .white
                }
            }
        }
    }
    
    func updateDifficulty() {
        guard case .timeAttack(let duration) = gameMode else { return }
        
        let elapsed = CACurrentMediaTime() - gameStartTime
        let newLevel = Int(elapsed / 15) + 1
        
        if newLevel > currentSpeedLevel {
            currentSpeedLevel = newLevel
            speedMultiplier = 1.0 + CGFloat(currentSpeedLevel - 1) * 0.3
            showSpeedIncreaseNotification()
        }
    }
    
    func showSpeedIncreaseNotification() {
        let notificationLabel = UILabel()
        notificationLabel.text = "⚡ Speed Level \(currentSpeedLevel) ⚡"
        notificationLabel.font = UIFont.boldSystemFont(ofSize: 28)
        notificationLabel.textColor = UIColor(red: 1.0, green: 0.8, blue: 0.2, alpha: 1.0)
        notificationLabel.textAlignment = .center
        notificationLabel.translatesAutoresizingMaskIntoConstraints = false
        notificationLabel.layer.shadowColor = UIColor.black.cgColor
        notificationLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        notificationLabel.layer.shadowOpacity = 0.8
        notificationLabel.layer.shadowRadius = 6
        
        view.addSubview(notificationLabel)
        
        NSLayoutConstraint.activate([
            notificationLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            notificationLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -50)
        ])
        
        notificationLabel.alpha = 0
        notificationLabel.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        
        UIView.animate(withDuration: 0.3, animations: {
            notificationLabel.alpha = 1.0
            notificationLabel.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        }) { _ in
            UIView.animate(withDuration: 0.2, delay: 1.0, options: [], animations: {
                notificationLabel.alpha = 0
                notificationLabel.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            }) { _ in
                notificationLabel.removeFromSuperview()
            }
        }
    }
    
    func endTimeAttackGame() {
        haltGame()
        
        let alert = UIAlertController(title: "Time's Up!", message: "Your final score: \(currentScore)\n\nDo you want to save this record?", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Save", style: .default, handler: { [weak self] _ in
            guard let self = self else { return }
            if case .timeAttack(let duration) = self.gameMode {
                TimeAttackRecordManager.shared.saveRecord(score: self.currentScore, duration: duration)
            }
            self.navigationController?.popViewController(animated: true)
        }))
        
        alert.addAction(UIAlertAction(title: "Discard", style: .destructive, handler: { [weak self] _ in
            self?.navigationController?.popViewController(animated: true)
        }))
        
        present(alert, animated: true, completion: nil)
    }
    
    func checkPaddleCollisions() {
        let paddleFrame = paddleView.frame
        
        for (index, tile) in fallingTiles.enumerated().reversed() {
            if tile.frame.intersects(paddleFrame) {
                handleTileCaught(tile, at: index)
            }
        }
    }
    
    func handleTileCaught(_ tile: FallingTileView, at index: Int) {
        let scoreChange: Int
        
        if tile.isPositiveTile {
            scoreChange = tile.scoreValue
            currentScore += tile.scoreValue
        } else {
            scoreChange = tile.scoreValue
            currentScore = max(0, currentScore + tile.scoreValue)
        }
        
        updateScoreDisplay()
        animatePaddleHit()
        animateTileHit(tile)
        showScoreChangeAnimation(value: scoreChange, at: tile.center, isPositive: tile.isPositiveTile)
        
        fallingTiles.remove(at: index)
        tile.removeFromSuperview()
    }
    
    func updateFallingTiles() {
        for (index, tile) in fallingTiles.enumerated().reversed() {
            tile.center.y += tile.fallSpeed
            
            if tile.frame.origin.y > gameContainerView.bounds.height + 20 {
                tile.removeFromSuperview()
                fallingTiles.remove(at: index)
            }
        }
    }
    
    func spawnTilesIfNeeded() {
        let currentTime = CACurrentMediaTime()
        if currentTime - lastTileSpawnTime >= tileSpawnInterval {
            spawnRandomTile()
            lastTileSpawnTime = currentTime
        }
    }
    
    func spawnRandomTile() {
        let shouldSpawnPositive = Int.random(in: 0...2) != 0
        let tile = FallingTileView(isPositive: shouldSpawnPositive, mahjongTiles: allMahjongTiles, speedMultiplier: speedMultiplier)
        
        let maxX = gameContainerView.bounds.width - tile.bounds.width
        let randomX = CGFloat.random(in: 0...maxX)
        tile.center = CGPoint(x: randomX + tile.bounds.width / 2, y: -tile.bounds.height)
        
        gameContainerView.addSubview(tile)
        fallingTiles.append(tile)
    }
    
    func updateScoreDisplay() {
        scoreLabelView.text = "Score: \(currentScore)"
        animateScoreUpdate()
    }
    
    func animateScoreUpdate() {
        UIView.animate(withDuration: 0.2, animations: {
            self.scoreLabelView.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        }) { _ in
            UIView.animate(withDuration: 0.2) {
                self.scoreLabelView.transform = .identity
            }
        }
    }
    
    func animatePaddleHit() {
        UIView.animate(withDuration: 0.1, animations: {
            self.paddleView.backgroundColor = UIColor(red: 1.0, green: 1.0, blue: 0.0, alpha: 0.95)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.paddleView.backgroundColor = UIColor(red: 0.2, green: 0.8, blue: 0.5, alpha: 0.95)
            }
        }
    }
    
    func animateTileHit(_ tile: FallingTileView) {
        UIView.animate(withDuration: 0.2, animations: {
            tile.alpha = 0
            tile.transform = CGAffineTransform(scaleX: 1.5, y: 1.5)
        })
    }
    
    func showScoreChangeAnimation(value: Int, at position: CGPoint, isPositive: Bool) {
        let scoreLabel = UILabel()
        
        if isPositive {
            scoreLabel.text = "+\(value)"
            scoreLabel.textColor = UIColor(red: 0.2, green: 1.0, blue: 0.3, alpha: 1.0)
        } else {
            scoreLabel.text = "\(value)"
            scoreLabel.textColor = UIColor(red: 1.0, green: 0.2, blue: 0.2, alpha: 1.0)
        }
        
        scoreLabel.font = UIFont.boldSystemFont(ofSize: 32)
        scoreLabel.textAlignment = .center
        scoreLabel.sizeToFit()
        scoreLabel.center = position
        
        scoreLabel.layer.shadowColor = UIColor.black.cgColor
        scoreLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        scoreLabel.layer.shadowOpacity = 0.8
        scoreLabel.layer.shadowRadius = 4
        
        gameContainerView.addSubview(scoreLabel)
        
        UIView.animate(withDuration: 1.0, delay: 0, options: .curveEaseOut, animations: {
            scoreLabel.center.y -= 80
            scoreLabel.alpha = 0
            scoreLabel.transform = CGAffineTransform(scaleX: 1.5, y: 1.5)
        }) { _ in
            scoreLabel.removeFromSuperview()
        }
    }
}

