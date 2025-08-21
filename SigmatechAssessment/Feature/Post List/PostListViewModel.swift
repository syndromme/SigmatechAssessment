//
//  PostListViewModel.swift
//  SigmatechAssessment
//
//  Created by syndromme on 21/08/25.
//

import RxSwift
import Foundation

class PostListViewModel: ObservableObject {
    @Published var posts: [Post] = []
    @Published var isLoading = false
    @Published var error: String?

    private let useCase: PostUseCase
    private let disposeBag = DisposeBag()

    init(useCase: PostUseCase) {
        self.useCase = useCase
    }
    
    func loadPosts() {
        isLoading = true
        error = nil
        useCase.fetchPosts().observeOn(MainScheduler.instance).subscribe(onNext: { [weak self] posts in
            self?.posts = posts
            self?.isLoading = false
        }, onError: { [weak self] error in
            self?.error = error.localizedDescription
            self?.isLoading = false
        }).disposed(by: disposeBag)
    }
}
