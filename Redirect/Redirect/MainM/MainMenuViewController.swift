

import UIKit

class MainMenuViewController: UIViewController {
    
    var backdropImageView: UIImageView!
    var overlayDimmer: UIView!
    var titleLabelView: UILabel!
    var commenceButton: UIButton!
    var chronicleButton: UIButton!
    var manifestButton: UIButton!
    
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

