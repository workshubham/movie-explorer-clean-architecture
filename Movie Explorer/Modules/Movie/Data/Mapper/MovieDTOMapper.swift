//
//  MovieDTOMapper.swift
//  Movie Explorer
//
//  Created by Shubham Arora on 15/08/25.
//

import Foundation

protocol MovieDTOMapper {
    func map(_ data: MoviesDataModel) -> [MovieEntity]
}
