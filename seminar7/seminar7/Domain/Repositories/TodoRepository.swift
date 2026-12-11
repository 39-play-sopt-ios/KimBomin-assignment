//
//  TodoRespository.swift
//  seminar7
//
//  Created by 김보민 on 12/11/26.
//

import Foundation

protocol TodoRepository: Sendable {
    func fetchTodos() async throws -> [TodoItem]
}
