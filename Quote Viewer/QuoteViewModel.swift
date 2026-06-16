//
//  QuoteViewModel.swift
//  Quote Viewer
//
//  Created by Sithum Raigamage on 2025-11-19.
//

import Foundation
import Combine
import SwiftUI

@MainActor
final class QuoteViewModel: ObservableObject {
    
    @Published var quotes: [QuoteModel] = []
    @Published var isLoading: Bool = false
    @Published var error: String? = nil
    @AppStorage("likes") var likes: Int = 0
    
    
    private let quoteService: QuoteServiceProtocol
    
    
    init(quoteService: QuoteServiceProtocol = QuoteService()) {
        self.quoteService = quoteService
        Task{
            await loadQuote()
        }
    }
    
    func loadQuote() async {
        
        isLoading = true
        error = nil
        
        do {
            let fetchedQuote = try await quoteService.fetchQuotes()
            self.quotes = fetchedQuote
            print("quotes:\(quotes)")
        } catch {
            self.error = "Failed to load quotes"
        }
        isLoading = false
    }
    
    
    func likeQuote() {
        likes+=1
    }
    
}
