//
//  TodoRowView.swift
//  seminar7
//
//  Created by 김보민 on 12/11/26.
//

import SwiftUI

struct TodoRowView: View {
    let todo: TodoItem

    var body: some View {
        HStack {
            Image(
                systemName: todo.isCompleted
                    ? "checkmark.circle.fill"
                    : "circle"
            )

            Text(todo.title)
        }
    }
}

#Preview {
    TodoRowView(
        todo: TodoItem(id: 1, title: "세미나 복습하기", isCompleted: true)
    )
}
