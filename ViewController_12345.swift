import UIKit

class ViewController_12345: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var titleLabel: UILabel?
    @IBOutlet weak var actionButton: UIButton?
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // Additional setup before the view appears
    }
    
    // MARK: - UI Setup
    private func setupUI() {
        title = "Sample View Controller"
        view.backgroundColor = .systemBackground
        
        // Configure title label
        titleLabel?.text = "Welcome to iOS App"
        titleLabel?.textAlignment = .center
        titleLabel?.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        
        // Configure action button
        actionButton?.setTitle("Tap Me", for: .normal)
        actionButton?.backgroundColor = .systemBlue
        actionButton?.layer.cornerRadius = 8
        actionButton?.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
    }
    
    // MARK: - Actions
    @objc private func buttonTapped() {
        print("Button was tapped!")
        
        // Example of showing an alert
        let alert = UIAlertController(title: "Hello", message: "You tapped the button!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    // MARK: - Helper Methods
    private func updateUI() {
        // Any UI updates can be handled here
    }
}