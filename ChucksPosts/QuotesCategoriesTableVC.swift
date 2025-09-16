import UIKit

class QuotesCategoriesTableVC: UITableViewController {
    
    private var chucksQuoteManager = ChucksQuoteManager.shared
    
    private var quoteCategories: [String] = [] {
        didSet {
            tableView.reloadData()
        }
    }
    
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
        quoteCategories = chucksQuoteManager.getQuotesCategories()
    }

    override func numberOfSections(in tableView: UITableView) -> Int {
        return quoteCategories.count
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return currentQuotes.count
    }
    
    override func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let view = UILabel()
        view.text = quoteCategories[section]
        view.textAlignment = .center
        view.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        return view
    }
   
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        var config = UIListContentConfiguration.cell()
        
        config.text = currentQuotes[indexPath.row].quoteText
        cell.contentConfiguration = config

        return cell
    }
}
