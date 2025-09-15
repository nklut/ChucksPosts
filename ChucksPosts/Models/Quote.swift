
// placeholder
var quotesList: [Quote] = []
//

struct Quote {
    let quoteText: String
    let quoteCategory: String
}


class ChucksQuote {
    
    static let shared = ChucksQuote()
    
    private init(){}
    
    func getRandomQuote() -> Quote {
        // Placeholder
        let rn = Int.random(in: 1...100)
        let quoteText = "Random quote n\(rn)"
        let quoteCategory = "Joke\(rn - 1)"
        
        let quote = Quote(quoteText: quoteText, quoteCategory: quoteCategory)
        
        return quote
    }
    
    func addQuoteToList() {
        
    }
    
    func getQuotesList() -> [Quote] {
        
        // Placeholder
        return quotesList

    }
    
    func getQuotesCategories() -> [String] {
        var categories: [String] = []
        
        for q in quotesList {
            if !categories.contains(q.quoteCategory) {
                categories.append(q.quoteCategory)
            }
        }
        
        return categories
    }
}
