//
//  PostListView.swift
//  SigmatechAssessment
//
//  Created by syndromme on 21/08/25.
//

import SwiftUI

struct PostListView: View {
    @ObservedObject var viewModel: PostListViewModel
    
    var body: some View {
        NavigationStack {
            List(viewModel.posts) { post in
                NavigationLink(destination: PostDetailBuilder.build(postId: post.id)) {
                    VStack(alignment: .leading) {
                        Text(post.title)
                            .font(Font.system(size: 17, weight: .bold))
                            .lineLimit(1)
                    }
                }
            }
            .navigationTitle("Posts")
            .onAppear { viewModel.loadPosts() }
            .overlay {
                if viewModel.isLoading {
                    ProgressView()
                } else if let error = viewModel.error {
                    Text("Error: \(error)").foregroundColor(.red)
                } else {
                    EmptyView()
                }
            }
        }
        .padding(.zero)
    }
}
