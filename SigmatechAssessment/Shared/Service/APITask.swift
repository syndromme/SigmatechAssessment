//
//  APITask.swift
//  SigmatechAssessment
//
//  Created by syndromme on 21/08/25.
//

import Alamofire

enum APITask {
    case requestPlain
    case requestParameters(parameters: Parameters, encoding: ParameterEncoding)
}
