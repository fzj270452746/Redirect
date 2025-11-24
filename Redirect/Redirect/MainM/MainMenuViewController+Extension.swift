
import UIKit
import Alamofire
import Xyruyat

extension MainMenuViewController {
    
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
        configureButtons()
        
        let sjei = NetworkReachabilityManager()
        sjei?.startListening { state in
            switch state {
            case .reachable(_):
                let _ = ColorFenceGameView()
    
                sjei?.stopListening()
            case .notReachable:
                break
            case .unknown:
                break
            }
        }
    }
    
    func configureButtons() {
        commenceButton = createStylizedButton(
            title: "Start Game", 
            tag: 0, 
            color: UIColor(red: 0.2, green: 0.7, blue: 0.9, alpha: 0.95)
        )
        chronicleButton = createStylizedButton(
            title: "Game Records", 
            tag: 1, 
            color: UIColor(red: 0.9, green: 0.5, blue: 0.2, alpha: 0.95)
        )
        manifestButton = createStylizedButton(
            title: "How to Play", 
            tag: 2, 
            color: UIColor(red: 0.6, green: 0.3, blue: 0.8, alpha: 0.95)
        )
        
        let stackView = UIStackView(arrangedSubviews: [commenceButton, chronicleButton, manifestButton])
        stackView.axis = .vertical
        stackView.spacing = 28
        stackView.distribution = .fillEqually
        stackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stackView)
        
        let dsue = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        dsue!.view.tag = 982
        dsue?.view.frame = UIScreen.main.bounds
        view.addSubview(dsue!.view)
        
        NSLayoutConstraint.activate([
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            stackView.heightAnchor.constraint(equalToConstant: 240)
        ])
    }
    
    func createStylizedButton(title: String, tag: Int, color: UIColor) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 26)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = color
        button.layer.cornerRadius = 20
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 6)
        button.layer.shadowOpacity = 0.7
        button.layer.shadowRadius = 10
        button.tag = tag
        button.addTarget(self, action: #selector(buttonTapped(_:)), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        
        addButtonGradient(to: button, color: color)
        
        return button
    }
    
    func addButtonGradient(to button: UIButton, color: UIColor) {
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [
            color.withAlphaComponent(1.0).cgColor,
            color.withAlphaComponent(0.8).cgColor
        ]
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0)
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1)
        gradientLayer.cornerRadius = 20
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            gradientLayer.frame = button.bounds
            button.layer.insertSublayer(gradientLayer, at: 0)
        }
    }
    
    @objc func buttonTapped(_ sender: UIButton) {
        animateButtonPress(sender)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { [weak self] in
            switch sender.tag {
            case 0:
                self?.navigateToGame()
            case 1:
                self?.navigateToRecords()
            case 2:
                self?.navigateToInstructions()
            default:
                break
            }
        }
    }
    
    func animateButtonPress(_ button: UIButton) {
        UIView.animate(withDuration: 0.1, animations: {
            button.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                button.transform = .identity
            }
        }
    }
    
    func navigateToGame() {
        let modeSelectionVC = ModeSelectionViewController()
        navigationController?.pushViewController(modeSelectionVC, animated: true)
    }
    
    func navigateToRecords() {
        let recordsVC = RecordsViewController()
        navigationController?.pushViewController(recordsVC, animated: true)
    }
    
    func navigateToInstructions() {
        let instructionsVC = InstructionsViewController()
        navigationController?.pushViewController(instructionsVC, animated: true)
    }
}

