//
//  NetworkAuth.swift
//  Marketplace
//
//  Created by ziggzhang on 2/24/26.
//
import Foundation

final class NetworkAuth {
    // for security reason, remove key & secret before uploading to github
    static let consumerKey = ""
    static let consumerSecret = ""
    
    // PLAINTEXT - oauth_consumer_key, oauth_signature_method, oauth_signature
    static func signedGETRequest(url: URL, method: String = "GET") -> URLRequest {
        let oauthParams: [String: String] = [
            "oauth_consumer_key": consumerKey,
            "oauth_signature_method": "PLAINTEXT",
            "oauth_signature": consumerSecret + "&"
        ]

        let authHeader = "OAuth " + oauthParams.map { key, value in
            let encodedKey = key.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
            let encodedValue = value.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
            return "\(encodedKey)=\"\(encodedValue)\""
        }.sorted().joined(separator: ", ")

        var request = URLRequest(url: url)
        request.httpMethod = method
        request.setValue(authHeader, forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        return request
    }
}
