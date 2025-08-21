//
//  PostWorker.swift
//  SigmatechAssessment
//
//  Created by syndromme on 21/08/25.
//


import RxSwift

class PostWorker {
    private let api: APIProvider

    init(api: APIProvider) {
        self.api = api
    }
    
    func fetchPosts() -> Observable<[Post]> {
        return api.request(APIService.posts).do(onNext: { (response) in
            print(response)
        }).catchError { error in
            if let err = error as? AppError {
                print("⚠️ API failed: \(err.errorDescription ?? "")")
                return Observable.error(error)
            }
            return Observable.just([])
        }
    }
    
    func fetchPost(id: Int) -> Observable<Post?> {
        return api.request(APIService.post(id: id)).do(onNext: { (response) in
            print(response ?? "")
        }).catchError { error in
            if let err = error as? AppError {
                print("⚠️ API failed: \(err.errorDescription ?? "")")
                return Observable.error(error)
            }
            return Observable.empty()
        }
    }
}
