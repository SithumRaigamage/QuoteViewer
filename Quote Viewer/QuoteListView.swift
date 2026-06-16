//
//  QuoteListView.swift
//  Quote Viewer
//
//  Created by Sithum Raigamage on 2025-11-19.
//

import SwiftUI

struct QuoteListView: View {
    @StateObject private var vm = QuoteViewModel()
    var body: some View {
        VStack {
            Text("Quote Viewer")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(Color(.blue))
            
            Spacer()
            
            if vm.isLoading {
                ProgressView()
            } else if let error = vm.error {
                Text(error)
                    .foregroundColor(.red)
            } else {
                List(vm.quotes) {quote in
                    VStack(alignment: .leading) {
                        Text("“\(quote.quote)”")
                            .font(.headline)
                        
                        Text("- \(quote.author)")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    
                    
                }
            }
            
            Spacer()
            
            
            
        }
        .padding()
    }
}

#Preview {
    QuoteListView()
}
