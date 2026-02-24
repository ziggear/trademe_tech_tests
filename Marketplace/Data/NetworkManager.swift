//
//  NetworkManager.swift
//  Marketplace
//
//  Created by ziggzhang on 2/24/26.
//
import SwiftUI
import Foundation

struct NetworkEndpoints {
    static let latestListings = "/v1/listings/latest.json"
}

/**
 A singleton network manager access to trademe APIs
 */
class NetworkManager {
    // singleton
    static let shared = NetworkManager()
    
    private init() { }
    
    private let baseURL = "https://api.tmsandbox.co.nz"
    
    func get<T: Decodable> (path: String,
                            queryItems: [URLQueryItem]? = nil,
                            completion: @escaping (Result<T, Error>) -> Void) {
        var urlComponents = URLComponents(string: baseURL + path)!
        urlComponents.queryItems = queryItems
        
        guard let url = urlComponents.url else {
            completion(.failure(NSError(domain: "Marketplace.NetworkManager", code: -1, userInfo: [NSLocalizedDescriptionKey: "Invalid URL"])))
            return
        }
        
        let request = NetworkAuth.signedGETRequest(url: url)
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                if let error = error {
                    completion(.failure(error))
                    return
                }
                
                guard let data = data else {
                    completion(.failure(NSError(domain: "Marketplace.NetworkManager", code: -1, userInfo: [NSLocalizedDescriptionKey: "No data"])))
                    return
                }
                
                guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
                    let msg = String(data: data, encoding: .utf8) ?? "Unknown error"
                    completion(.failure(NSError(domain: "Marketplace.NetworkManager", code: (response as? HTTPURLResponse)?.statusCode ?? -1, userInfo: [NSLocalizedDescriptionKey: msg])))
                    return
                }

                do {
                    let decoded = try JSONDecoder().decode(T.self, from: data)
                    completion(.success(decoded))
                } catch {
                    completion(.failure(error))
                }
            }
        }.resume()
    }
}
