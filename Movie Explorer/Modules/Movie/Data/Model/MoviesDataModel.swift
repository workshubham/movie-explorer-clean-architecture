//
//  MoviesDataModel.swift
//  Movie Explorer
//
//  Created by Shubham Arora on 15/08/25.
//

import Foundation

struct MoviesDataModel {
    let page: Int
    let movies: [MovieItemDataModel]
    let totalPages, totalResults: Int
}

extension MoviesDataModel: Decodable {
    
    enum CodingKeys: String, CodingKey {
        case page
        case movies = "results"
        case totalPages = "total_pages"
        case totalResults = "total_results"
    }
}
