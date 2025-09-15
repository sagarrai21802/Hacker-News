//
//  Networking .swift
//  HXKR NEWS
//
//  Created by Sagar Rai on 29/07/2025.
//

import Foundation
class Networking : ObservableObject {
   @Published var posts = [Story]()
    func datafetching(){
//       let url =
        if let url = URL(string: "http://hn.algolia.com/api/v1/search?tags=front_page") {
            let session = URLSession(configuration: .default)
            let task = session.dataTask(with: url) { (data, response, error) in
                if error == nil {
                    let decoder = JSONDecoder()
                    if let safedata = data {
                        do {
                            let results = try decoder.decode(HackerNewsResponse.self , from: safedata)
                            DispatchQueue.main.async {
                                self.posts = results.hits
                            }
                        } catch
                        {
                            print(error)
                        }
                    }

                }
            }
            task.resume()
        }
        
    }
    
    
}
