//
//  PostUseCase.swift
//  SigmatechAssessment
//
//  Created by syndromme on 21/08/25.
//

import RxSwift

class PostUseCase {
    private let worker: PostWorker

    init(worker: PostWorker) {
        self.worker = worker
    }
    
    func fetchPosts() -> Observable<[Post]> {
        return worker.fetchPosts().observeOn(MainScheduler.instance)
    }
    
    func fetchPost(id: Int) -> Observable<Post?> {
        return worker.fetchPost(id: id).observeOn(MainScheduler.instance)
    }
    
}
