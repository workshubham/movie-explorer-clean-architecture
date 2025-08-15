//
//  DefaultMovieDTOMapper.swift
//  Movie Explorer
//
//  Created by Shubham Arora on 15/08/25.
//

import Foundation

struct DefaultMovieDTOMapper: MovieDTOMapper {
    
    func map(_ data: MoviesDataModel) -> [MovieEntity] {
        return data.movies.map { data in
            return MovieEntity(id: data.id, title: data.title, posterPath: data.posterPath,
                               overview: data.overview, voteCount: data.voteCount)
        }
    }
}
