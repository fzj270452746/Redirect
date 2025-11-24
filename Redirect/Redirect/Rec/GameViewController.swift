//
//  GameViewController.swift
//  Redirect
//
//  Created by Zhao on 2025/11/22.
//

import UIKit

class GameViewController: UIViewController {
    
    var backdropImageView: UIImageView!
    var overlayDimmer: UIView!
    var scoreLabelView: UILabel!
    var timerLabelView: UILabel!
    var retreatButton: UIButton!
    
    var gameMode: GameMode = .endless
    
    var paddleView: UIView!
    var gameContainerView: UIView!
    var paddleBottomConstraint: NSLayoutConstraint!
    var paddleWidthConstraint: NSLayoutConstraint!
    var paddleHeightConstraint: NSLayoutConstraint!
    var paddleLeadingConstraint: NSLayoutConstraint!
    
    var fallingTiles: [FallingTileView] = []
    var currentScore: Int = 0
    var isGameActive: Bool = false
    
    var displayLink: CADisplayLink?
    
    var lastTileSpawnTime: TimeInterval = 0
    var tileSpawnInterval: TimeInterval = 1.0
    var baseFallSpeedMin: CGFloat = 3.0
    var baseFallSpeedMax: CGFloat = 5.5
    var speedMultiplier: CGFloat = 1.0
    var currentSpeedLevel: Int = 1
    
    var allMahjongTiles: [RedirectModel] = []
    
    var gameStartTime: TimeInterval = 0
    var remainingTime: Int = 0
    var gameDuration: Int = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureMahjongTiles()
        configureBackdrop()
        configureGameComponents()
        configureGestures()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        positionPaddleInitially()
        commenceGame()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        haltGame()
    }
    
    deinit {
        displayLink?.invalidate()
    }
}

