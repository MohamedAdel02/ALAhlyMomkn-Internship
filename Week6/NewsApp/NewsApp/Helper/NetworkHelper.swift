//
//  NetworkHelper.swift
//  NewsApp
//
//  Created by Mohamed Adel on 29/07/2026.
//

import Foundation
 
enum APIEnvironment {
 
    case production
 
    var baseURL: String {
        switch self {
        case .production:
            return "https://newsapi.org/"
        }
    }
 
    var version: String {
        switch self {
        case .production:
            return "v2"
        }
    }
}
 
enum HTTPMethod: String {
    
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}
 
struct HTTPRequest {
    
    var url: URL
    var method: HTTPMethod = .get
    var body: Data?
    var headers: [String: String] = [:]
    var queryItems: [URLQueryItem] = []
}
 
enum NewsPath: String {
    case topHeadlines = "top-headlines"
}

enum NewsEndpoint {
    
    case topHeadlines(country: String)
    
    private var environment: APIEnvironment { .production }
    
    private var path: String {
        switch self {
        case .topHeadlines:
            return NewsPath.topHeadlines.rawValue
        }
    }
    
    private var queryItems: [URLQueryItem] {
        switch self {
        case .topHeadlines(let country):
            return [
                URLQueryItem(name: "country", value: country),
                URLQueryItem(name: "apiKey", value: Secrets.apiKey)
            ]
        }
    }
        
        
    func asHTTPRequest() throws -> HTTPRequest {
        let fullURLString = environment.baseURL + environment.version + "/" + path
        
        guard var components = URLComponents(string: fullURLString) else {
            throw NetworkError.invalidURL
        }
        components.queryItems = queryItems
        
        guard let url = components.url else {
            throw NetworkError.invalidURL
        }
        
        return HTTPRequest(url: url, method: .get, headers: [:], queryItems: queryItems)
    }
}
