//
//  Environment+Extension.swift
//  Movie Explorer
//
//  Created by Shubham Arora on 15/08/25.
//

import Foundation

extension APIEnvironment {
    
    // We can add scheme conditions here to chane environment accordingly
    
    static var current: APIEnvironment {
        APIEnvironment(baseURL: URL(string: "https://prod.example.com")!)
    }
}
