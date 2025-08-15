//
//  WebServiceManagerProtocol.swift
//  Movie Explorer
//
//  Created by Shubham Arora on 15/08/25.
//

import Foundation

enum HTTPMethod: String {
    case get = "GET"
}

protocol APIRequestable {
    var path: String { get }
    var httpMethod: HTTPMethod { get }
    var headers: [String: String]? { get }
}

extension APIRequestable {
    func asURLRequest() -> URLRequest {
        var url = APIEnvironment.current.baseURL.appendingPathComponent(path)
        var request = URLRequest(url: url)
        request.httpMethod = httpMethod.rawValue
        request.allHTTPHeaderFields = headers
        return request
    }
}

protocol WebServiceManagerProtocol {
    func fireRequest<A: APIRequestable, T: Decodable>(_ request: A, responseType: T.Type) async throws -> T
}
