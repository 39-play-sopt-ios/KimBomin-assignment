//
//  DefaultTodoRepository.swift
//  seminar7
//
//  Created by 김보민 on 12/11/26.
//

import Foundation

struct DefaultTodoRepository: TodoRepository {
    private let service: any TodoService

    init(service: any TodoService) {
        self.service = service
    }

    func fetchTodos() async throws -> [TodoItem] {
        let response = try await service.fetchTodos()

        return response.map { dto in
            TodoItem(
                id: dto.id,
                title: dto.title,
                isCompleted: dto.completed
            )
        }
    }
}
