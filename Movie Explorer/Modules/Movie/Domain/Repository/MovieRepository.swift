//
//  MovieRepository.swift
//  Movie Explorer
//
//  Created by Shubham Arora on 15/08/25.
//

import Foundation

protocol MovieRepository {
    
    func fetchPopularMovies(accessBehaviour: CacheAccessBehaviour) async throws -> [MovieEntity]
}
