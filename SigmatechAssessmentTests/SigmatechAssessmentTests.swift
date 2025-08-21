//
//  SigmatechAssessmentTests.swift
//  SigmatechAssessmentTests
//
//  Created by syndromme on 21/08/25.
//

import XCTest
import RxSwift
@testable import SigmatechAssessment

final class SigmatechAssessmentTests: XCTestCase {
    
    var disposeBag: DisposeBag!
    var api: APIProvider!
    var worker: PostWorker!
    
    override func setUp() {
        disposeBag = DisposeBag()
        api = APIProvider()
        worker = PostWorker(api: api)
    }
    
    func testFetchPostsSuccess() {
        // Given
        let expected = [Post(id: 1, title: "Test", body: "Body")]
        api.mockPosts = expected

        let expectation = self.expectation(description: "FetchPostsSuccess")

        // When
        worker.fetchPosts()
            .subscribe(onSuccess: { posts in
                // Then
                XCTAssertEqual(posts.count, 1)
                XCTAssertEqual(posts.first?.title, "Test")
                expectation.fulfill()
            }, onFailure: { error in
                XCTFail("Should not fail: \(error)")
            })
            .disposed(by: disposeBag)

        waitForExpectations(timeout: 1, handler: nil)
    }

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        // Any test you write for XCTest can be annotated as throws and async.
        // Mark your test throws to produce an unexpected failure when your test encounters an uncaught error.
        // Mark your test async to allow awaiting for asynchronous code to complete. Check the results with assertions afterwards.
    }

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }

}
