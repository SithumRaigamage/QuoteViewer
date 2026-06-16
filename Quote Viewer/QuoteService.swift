//
//  QuoteService.swift
//  Quote Viewer
//
//  Created by Sithum Raigamage on 2025-11-19.
//

import Foundation

protocol QuoteServiceProtocol {
    func fetchQuotes() async throws -> [QuoteModel]
}

class QuoteService: QuoteServiceProtocol {
    
    
    func fetchQuotes() async throws -> [QuoteModel] {
        
        guard let url = URL(string: "https://dummyjson.com/quotes") else {
            throw URLError(.badURL)
        }
        
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        print("data: \(data)")
        
        print("response: \(response)")
        
        guard
                    let httpResponse = response as? HTTPURLResponse,
                    httpResponse.statusCode == 200
                else {
                    throw URLError(.badServerResponse)
                }

        let wrapper = try JSONDecoder().decode(QuoteModelResponse.self, from: data)
        
        print("decoded: \(wrapper)")
        
        return wrapper.quotes
        
    }
    
}
