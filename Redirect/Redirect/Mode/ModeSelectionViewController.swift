//
//  ModeSelectionViewController.swift
//  Redirect
//
//  Created by Zhao on 2025/11/22.
//

import UIKit

class ModeSelectionViewController: UIViewController {
    
    var backdropImageView: UIImageView!
    var overlayDimmer: UIView!
    var titleLabelView: UILabel!
    var retreatButton: UIButton!
    var scrollView: UIScrollView!
    var contentView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureBackdrop()
        configureComponents()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
}

