//
//  MovieAPI.swift
//  Movie Explorer
//
//  Created by Shubham Arora on 15/08/25.
//

import Foundation

enum MovieAPI: APIRequestable {
    
    case popular
    
    var path: String {
        return "movie/popular"
    }
    
    var httpMethod: HTTPMethod {
        return .get
    }
    
    var headers: [String : String]? {
        return [:]
    }
    
}
