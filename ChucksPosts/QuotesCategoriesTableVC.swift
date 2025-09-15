import UIKit

class QuotesCategoriesTableVC: UITableViewController {
    
    private var quoteCategories: [String] = [] {
        didSet {
            tableView.reloadData()
        }
    }
    
    private var currentQuotes: [Quote] = [] {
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
        
        currentQuotes = quotesList
        quoteCategories = ChucksQuote.shared.getQuotesCategories()
        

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
    
        return view

    }

   
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        var config = UIListContentConfiguration.cell()
        
        config.text = currentQuotes[indexPath.row].quoteCategory
        config.secondaryText = currentQuotes[indexPath.row].quoteText
        cell.contentConfiguration = config

        return cell
    }
}
