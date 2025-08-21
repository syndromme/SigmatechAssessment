//
//  APIService.swift
//  SigmatechAssessment
//
//  Created by syndromme on 21/08/25.
//

import Alamofire
import Foundation

enum AppError: Swift.Error, LocalizedError {
    case networkError(Error)
    case serverError(code: Int, message: String)
    case decodingError(Error)
    case genericError(message: String)

    public var errorDescription: String? {
        get {
            switch self {
            case .serverError(_, let message):
                return message
            case .genericError(let message):
                return message
            case .decodingError(let error):
                return error.localizedDescription
            default :
                return localizedDescription
            }
        }
    }
}

enum APIService {
    case posts
    case post(id: Int)
}

extension APIService: APITarget {
    var baseURL: String {
        return "https://jsonplaceholder.typicode.com/"
    }
    
    var path: String {
        switch self {
        case .posts:
            return "posts"
        case .post(let id):
            return "posts/\(id)"
        default:
            return ""
        }
    }
    
    var method: HTTPMethod {
        switch self {
        default:
            return .get
        }
    }
    
    var task: APITask {
        switch self {
        default:
            return .requestPlain
        }
    }
    
    var headers: HTTPHeaders? {
        return ["Content-Type": "application/json"]
    }
}
