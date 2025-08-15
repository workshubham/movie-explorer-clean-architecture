//
//  ResponseDecoderProtocol.swift
//  Movie Explorer
//
//  Created by Shubham Arora on 15/08/25.
//

import Foundation

protocol ResponseDecoder {
    func decode<T: Decodable>(_ data: Data) throws -> T
}
