//
//  WebServiceManager.swift
//  Movie Explorer
//
//  Created by Shubham Arora on 15/08/25.
//

import Foundation

final class WebServiceManager: WebServiceManagerProtocol {
    
    // Added session as dependency so that in case we want to fetch something in background we can change session
    private let session: URLSession
    private let decoder: ResponseDecoder

    init(decoder: ResponseDecoder = JSONResponseDecoder(),
         session: URLSession = URLSession.shared) {
        self.decoder = decoder
        self.session = session
    }
    
    func fireRequest<R, T>(_ request: R, responseType: T.Type) async throws -> T where T : Decodable, R: APIRequestable {
        
        let (data, response) = try await session.data(for: request.asURLRequest())
        
        guard let httpResponse = response as? HTTPURLResponse, (200..<300).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        let result: T = try decoder.decode(data)
        
        return result
    }
}
