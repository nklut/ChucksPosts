import Foundation
import RealmSwift

class quoteItemRealm: Object {
    @Persisted var quoteText: String
    @Persisted var quoteCategory: String
}

struct ChucksAPIResponse: Codable {
    var categories: [String]
    var value: String
}

final class ChucksQuoteManager {
    
    static let shared = ChucksQuoteManager()
    var quotesList: [quoteItemRealm] = []
    
    private init() {
        self.quotesList = fetchQuotes()
    }
    
    func getRandomQuote()  {
        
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
                let realm = try! Realm()
                let newQuote = quoteItemRealm()
                
                newQuote.quoteCategory = quoteCat
                newQuote.quoteText = quoteText
                
                try! realm.write {
                    realm.add(newQuote)
                }
                self.quotesList = self.fetchQuotes()
                
            } catch {
                print("Error while parsing. \(error.localizedDescription)")
            }
        }
        
        task.resume()
    }
    
    func fetchQuotes() -> [quoteItemRealm] {
        let realm = try! Realm()
        return realm.objects(quoteItemRealm.self).map { $0 }
    }
    
    func getQuotesCategories() -> [String] {
        var categories: [String] = []
        
        for q in fetchQuotes() {
            if !categories.contains(q.quoteCategory) {
                categories.append(q.quoteCategory)
            }
        }
        
        return categories
    }
}
