//
//  FallingTileView.swift
//  Redirect
//
//  Created by Zhao on 2025/11/22.
//

import UIKit

class FallingTileView: UIView {
    
    var isPositiveTile: Bool
    var scoreValue: Int
    var fallSpeed: CGFloat
    
    var contentImageView: UIImageView?
    var negativeLabelView: UILabel?
    
    init(isPositive: Bool, mahjongTiles: [RedirectModel], speedMultiplier: CGFloat = 1.0) {
        self.isPositiveTile = isPositive
        self.scoreValue = 0
        let baseSpeed = CGFloat.random(in: 3.0...5.5)
        self.fallSpeed = baseSpeed * speedMultiplier
        
        super.init(frame: .zero)
        
        if isPositive {
            configurePositiveTile(with: mahjongTiles)
        } else {
            configureNegativeTile()
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

