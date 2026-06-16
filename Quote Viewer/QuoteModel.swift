//
//  QuoteModel.swift
//  Quote Viewer
//
//  Created by Sithum Raigamage on 2025-11-19.
//

import Foundation

struct QuoteModel: Identifiable, Codable {    
    let id: Int
    let quote: String
    let author: String
}

struct QuoteModelResponse: Codable {
    let quotes: [QuoteModel]
    let total: Int
    let skip: Int
    let limit: Int
}
