import UIKit

class RandomQuoteVC: UIViewController {
    
    var tableViewController: QuotesTableVC?
    private let chucksQuote = ChucksQuoteManager.shared
    
    private lazy var quoteLabel: UILabel = {
        let view = UILabel()
        
        view.translatesAutoresizingMaskIntoConstraints = false
        view.numberOfLines = 0
        view.textAlignment = .center
        view.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        view.text = "Get your daily dose of Chucks quotes"
        
        return view
    }()
    
    private lazy var getQuoteButton: UIButton = {
        let view = UIButton(type: .roundedRect)
        
        view.translatesAutoresizingMaskIntoConstraints = false
        view.setTitle("Chucks quote", for: .normal)
        view.addTarget(self, action: #selector(didTapGetQuote), for: .touchUpInside)
        
        return view
    }()
    
    

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = "Chucks random quote"
        
        setupUI()
    }
    
    private func setupUI() {
        view.addSubview(quoteLabel)
        view.addSubview(getQuoteButton)
        
        let safeArea = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            
            quoteLabel.centerYAnchor.constraint(equalTo: safeArea.centerYAnchor),
            quoteLabel.leadingAnchor.constraint(equalTo: safeArea.leadingAnchor, constant: 16),
            quoteLabel.trailingAnchor.constraint(equalTo: safeArea.trailingAnchor, constant: -16),
            
            getQuoteButton.topAnchor.constraint(equalTo: quoteLabel.bottomAnchor, constant: 16),
            getQuoteButton.leadingAnchor.constraint(equalTo: quoteLabel.leadingAnchor),
            getQuoteButton.trailingAnchor.constraint(equalTo: quoteLabel.trailingAnchor),
            getQuoteButton.widthAnchor.constraint(equalToConstant: 20)
            
        ])
    }

    @objc private func didTapGetQuote() {
        
        chucksQuote.getRandomQuote { currentQuote in
            DispatchQueue.main.async { [self] in
                self.quoteLabel.text = currentQuote.quoteText
                quotesList.append(currentQuote)
            }
        }

    }
}

