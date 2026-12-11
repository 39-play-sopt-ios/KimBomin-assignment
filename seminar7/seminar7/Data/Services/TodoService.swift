//
//  TodoService.swift
//  seminar7
//
//  Created by 김보민 on 12/11/26.
//

import Foundation

protocol TodoService: Sendable {
    func fetchTodos() async throws -> [TodoDTO]
}
