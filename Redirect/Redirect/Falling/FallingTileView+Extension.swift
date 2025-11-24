//
//  FallingTileView+Extension.swift
//  Redirect
//
//  Created by Zhao on 2025/11/22.
//

import UIKit

extension FallingTileView {
    
    func configurePositiveTile(with mahjongTiles: [RedirectModel]) {
        guard let randomTile = mahjongTiles.randomElement() else { return }
        
        scoreValue = randomTile.value
        
        let tileWidth: CGFloat = 60
        let tileHeight: CGFloat = tileWidth * 1.3
        
        self.frame = CGRect(x: 0, y: 0, width: tileWidth, height: tileHeight)
        self.backgroundColor = .white
        self.layer.cornerRadius = 8
        self.clipsToBounds = true
        self.layer.borderWidth = 2
        self.layer.borderColor = UIColor.black.cgColor
        self.layer.shadowColor = UIColor.black.cgColor
        self.layer.shadowOffset = CGSize(width: 0, height: 2)
        self.layer.shadowOpacity = 0.5
        self.layer.shadowRadius = 4
        
        contentImageView = UIImageView(image: randomTile.image)
        contentImageView?.contentMode = .scaleAspectFill
        contentImageView?.clipsToBounds = true
        contentImageView?.translatesAutoresizingMaskIntoConstraints = false
        
        if let imageView = contentImageView {
            addSubview(imageView)
            NSLayoutConstraint.activate([
                imageView.topAnchor.constraint(equalTo: topAnchor),
                imageView.leadingAnchor.constraint(equalTo: leadingAnchor),
                imageView.trailingAnchor.constraint(equalTo: trailingAnchor),
                imageView.bottomAnchor.constraint(equalTo: bottomAnchor)
            ])
        }
    }
    
    func configureNegativeTile() {
        scoreValue = -Int.random(in: 1...10)
        
        let tileSize: CGFloat = 50
        self.frame = CGRect(x: 0, y: 0, width: tileSize, height: tileSize)
        self.layer.cornerRadius = 8
        self.layer.shadowColor = UIColor.black.cgColor
        self.layer.shadowOffset = CGSize(width: 0, height: 2)
        self.layer.shadowOpacity = 0.5
        self.layer.shadowRadius = 4
        
        let absValue = abs(scoreValue)
        self.backgroundColor = colorForNegativeValue(absValue)
        
        negativeLabelView = UILabel()
        negativeLabelView?.text = "\(scoreValue)"
        negativeLabelView?.font = UIFont.boldSystemFont(ofSize: 22)
        negativeLabelView?.textColor = .white
        negativeLabelView?.textAlignment = .center
        negativeLabelView?.translatesAutoresizingMaskIntoConstraints = false
        
        if let label = negativeLabelView {
            addSubview(label)
            NSLayoutConstraint.activate([
                label.centerXAnchor.constraint(equalTo: centerXAnchor),
                label.centerYAnchor.constraint(equalTo: centerYAnchor)
            ])
        }
    }
    
    func colorForNegativeValue(_ value: Int) -> UIColor {
        let colors: [UIColor] = [
            UIColor(red: 0.9, green: 0.2, blue: 0.2, alpha: 0.95),   // -1
            UIColor(red: 0.85, green: 0.15, blue: 0.25, alpha: 0.95), // -2
            UIColor(red: 0.8, green: 0.1, blue: 0.3, alpha: 0.95),    // -3
            UIColor(red: 0.75, green: 0.05, blue: 0.35, alpha: 0.95), // -4
            UIColor(red: 0.7, green: 0.0, blue: 0.4, alpha: 0.95),    // -5
            UIColor(red: 0.65, green: 0.0, blue: 0.45, alpha: 0.95),  // -6
            UIColor(red: 0.6, green: 0.0, blue: 0.5, alpha: 0.95),    // -7
            UIColor(red: 0.55, green: 0.0, blue: 0.55, alpha: 0.95),  // -8
            UIColor(red: 0.5, green: 0.0, blue: 0.6, alpha: 0.95),    // -9
            UIColor(red: 0.45, green: 0.0, blue: 0.65, alpha: 0.95)   // -10
        ]
        
        let index = min(value - 1, colors.count - 1)
        return colors[max(0, index)]
    }
}

