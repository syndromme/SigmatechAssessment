//
//  PostDetailBuilder.swift
//  SigmatechAssessment
//
//  Created by syndromme on 21/08/25.
//

import SwiftUI

class PostDetailBuilder {
    static func build(postId: Int) -> some View {
        let api = APIProvider()
        let worker = PostWorker(api: api)
        let useCase = PostUseCase(worker: worker)
        let viewModel = PostDetailViewModel(useCase: useCase)

        return PostDetailView(viewModel: viewModel, postId: postId)
    }
}
