import UIKit

class QuotesTableVC: UITableViewController {
    
    private var chucksQuoteManager = ChucksQuoteManager.shared
    
    private var currentQuotes: [quoteItemRealm] = [] {
        didSet {
            tableView.reloadData()
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        currentQuotes = chucksQuoteManager.fetchQuotes()
    }

    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return currentQuotes.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        var config = UIListContentConfiguration.cell()
        
        config.text = currentQuotes[indexPath.row].quoteText
        config.secondaryText = "Category: " + currentQuotes[indexPath.row].quoteCategory
        cell.contentConfiguration = config

        return cell
    }
}
