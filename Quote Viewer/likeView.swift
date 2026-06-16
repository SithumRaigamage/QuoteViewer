//
//  likeView.swift
//  Quote Viewer
//
//  Created by Sithum Raigamage on 2025-11-19.
//

import SwiftUI

struct likeView: View {
    @StateObject private var vm = QuoteViewModel()
    
    var body: some View {
        
        VStack(alignment: .leading){
            Button("Like ❤️") {
                vm.likeQuote()
            }
            .padding()
            .background(.red)
            .foregroundColor(.white)
            .cornerRadius(10)
                        
            Text("Likes: \(vm.likes)")
                .font(.headline)
                        
        }
        
        
    }
}

#Preview {
    likeView()
}
