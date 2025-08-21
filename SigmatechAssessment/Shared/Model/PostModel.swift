//
//  PostModel.swift
//  SigmatechAssessment
//
//  Created by syndromme on 21/08/25.
//

struct Post: Identifiable, Codable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
}
