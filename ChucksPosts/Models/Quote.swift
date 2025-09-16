import Foundation

// placeholder
var quotesList: [ChucksQuote] = []
//

struct ChucksQuote {
    var quoteText: String
    var quoteCategory: String
}

struct ChucksAPIResponse: Codable {
    var categories: [String]
    var value: String
}

final class ChucksQuoteManager {
    
    static let shared = ChucksQuoteManager()
    
    private init(){}
    
    func getRandomQuote(completion: ((ChucksQuote) -> Void)?)  {
        
        guard let url = URL(string: "https://api.chucknorris.io/jokes/random") else {
            print("Invalid Chuck API URL")
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                print("URL Request Error: \(error.localizedDescription)")
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
                print("URL Response error")
                return
            }
            
            guard let data else {
                print("Empty response")
                return
            }
            
            do {
                let message = try JSONDecoder().decode(ChucksAPIResponse.self, from: data)
                
                let quoteText = message.value
                let quoteCat = message.categories.first ?? "Uncategorized"
                let newQuote = ChucksQuote(quoteText: quoteText, quoteCategory: quoteCat)
                
                completion?(newQuote)
                
            } catch {
                print("Error while parsing. \(error.localizedDescription)")
            }
        }
        task.resume()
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
