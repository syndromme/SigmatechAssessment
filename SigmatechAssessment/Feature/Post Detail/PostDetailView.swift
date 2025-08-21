//
//  PostDetailView.swift
//  SigmatechAssessment
//
//  Created by syndromme on 21/08/25.
//

import SwiftUI

struct PostDetailView: View {
    @ObservedObject var viewModel: PostDetailViewModel
    let postId: Int
    
    var body: some View {
        NavigationStack {
            content
        }
        .navigationTitle("Post Detail")
        .onAppear{
            viewModel.loadPost(id: postId)
        }
    }
    
    @ViewBuilder
        private var content: some View {
            if let post = viewModel.post {
                ScrollView {
                    VStack(alignment: .leading) {
                        Text(post.title).font(.title).fontWeight(Font.Weight.heavy)
                        Text(post.body).padding(.top, 10).font(.body)
                    }
                }.padding(16)
            } else if viewModel.isLoading {
                ProgressView()
            } else if let error = viewModel.error {
                Text("Error: \(error)").foregroundColor(.red)
            } else {
                EmptyView()
            }
        }
}
