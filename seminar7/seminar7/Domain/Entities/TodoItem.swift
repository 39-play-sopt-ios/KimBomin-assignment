//
//  TodoItem.swift
//  seminar7
//
//  Created by 김보민 on 12/11/26.
//

import Foundation

struct TodoItem: Identifiable, Sendable {
    let id: Int
    let title: String
    let isCompleted: Bool
}
