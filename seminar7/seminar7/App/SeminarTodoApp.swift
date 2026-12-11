//
//  seminar7App.swift
//  seminar7
//
//  Created by 김보민 on 12/11/26.
//

import SwiftUI

@main
struct SeminarTodoApp: App {
    private let viewModel: TodoListViewModel

    init() {
        let service = MockTodoService()

        let repository = DefaultTodoRepository(
            service: service
        )

        let useCase = FetchTodosUseCase(
            repository: repository
        )

        viewModel = TodoListViewModel(
            fetchTodosUseCase: useCase
        )
    }

    var body: some Scene {
        WindowGroup {
            TodoListView(viewModel: viewModel)
        }
    }
}
