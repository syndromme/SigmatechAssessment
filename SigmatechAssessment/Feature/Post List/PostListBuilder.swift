//
//  PostListBuilder.swift
//  SigmatechAssessment
//
//  Created by syndromme on 21/08/25.
//

import SwiftUI

class PostListBuilder {
    static func build() -> some View {
        let api = APIProvider()
        let worker = PostWorker(api: api)
        let useCase = PostUseCase(worker: worker)
        let viewModel = PostListViewModel(useCase: useCase)

        return PostListView(viewModel: viewModel)
    }
}
