//
//  BaseRepository.swift
//  Movie Explorer
//
//  Created by Shubham Arora on 15/08/25.
//

import Foundation

class BaseRepository<R: APIRequestable, W: WebServiceManagerProtocol> {
    
    let webServiceManager: W
    
    init(webServiceManager: W = WebServiceManager()) {
        self.webServiceManager = webServiceManager
    }
    
    func fireRequest<T: Decodable>(_ request: R) async throws -> T {
        return try await webServiceManager.fireRequest(request, responseType: T)
    }
}
