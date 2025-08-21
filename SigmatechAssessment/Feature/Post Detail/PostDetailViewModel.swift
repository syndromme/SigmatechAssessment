//
//  PostDetailViewModel.swift
//  SigmatechAssessment
//
//  Created by syndromme on 21/08/25.
//

import RxSwift
import Foundation

final class PostDetailViewModel: ObservableObject {
    @Published var post: Post?
    @Published var isLoading = false
    @Published var error: String?

    private let useCase: PostUseCase
    private var disposeBag = DisposeBag()

    init(useCase: PostUseCase) {
        self.useCase = useCase
    }

    func loadPost(id: Int) {
        isLoading = true
        
        useCase.fetchPost(id: id).observeOn(MainScheduler.instance).subscribe(onNext: { [weak self] post in
            self?.post = post
            self?.isLoading = false
        }, onError: { [weak self] error in
            self?.error = error.localizedDescription
            self?.isLoading = false
        }).disposed(by: disposeBag)
    }
}
