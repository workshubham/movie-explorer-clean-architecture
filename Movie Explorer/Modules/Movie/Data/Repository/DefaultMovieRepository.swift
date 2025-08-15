//
//  DefaultMovieRepository.swift
//  Movie Explorer
//
//  Created by Shubham Arora on 15/08/25.
//

import Foundation

// Use when you want to enforce at the type level that a repository only works with a specific API type and possibly a specific networking implementation.
//final class DefaultMovieRepository: BaseRepository<MovieAPI, WebServiceManager>, MovieRepository {
//    
//    let movieDtoMapper: MovieDTOMapper
//    
//    init(movieDtoMapper: MovieDTOMapper = DefaultMovieDTOMapper()) {
//        self.movieDtoMapper = movieDtoMapper
//    }
//    
//    func fetchPopularMovies() async throws -> [MovieEntity] {
//        let data: MoviesDataModel = try await fireRequest(.popular)
//        return []
//    }
//}

// Use when you want maximum flexibility
final class DefaultMovieRepository: MovieRepository {
    
    let webServiceManager: WebServiceManagerProtocol
    let movieDtoMapper: MovieDTOMapper
    
    init(webServiceManager: WebServiceManagerProtocol = WebServiceManager(),
         movieDtoMapper: MovieDTOMapper = DefaultMovieDTOMapper()) {
        self.webServiceManager = webServiceManager
        self.movieDtoMapper = movieDtoMapper
    }
    
    func fetchPopularMovies(accessBehaviour: CacheAccessBehaviour = .firstAvailable) async throws -> [MovieEntity] {
        let result: [MovieEntity]
        switch accessBehaviour {
        case .firstAvailable:
            // try cache first if fail then try to fetch from API
            
            let data = try await webServiceManager.fireRequest(MovieAPI.popular, responseType: MoviesDataModel.self)
            result = movieDtoMapper.map(data)
        case .cacheOnly:
            return []
        }
        return result
    }
}
