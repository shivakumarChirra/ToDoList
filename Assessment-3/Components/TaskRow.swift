//
//  ToDoListComponant.swift
//  Assessment-3
//
//  Created by shiva on 13/09/25.
//

import SwiftUI
struct TaskRowView: View {
    var task: TaskEntity
    var completionToggle: () -> Void

    var body: some View {
        HStack {
            Circle()
                .fill(task.wrappedCategory.color)
                .frame(width: 40, height: 40)
                .overlay(Image(systemName: task.wrappedCategory.icon)
                    .foregroundColor(.white)
                    .font(.system(size: 12)))

            VStack(alignment: .leading) {
                Text(task.wrappedTitle)
                    .font(.headline)
                Text(task.date ?? Date(), style: .time)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }

            Spacer()

            Button(action: completionToggle) {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(.purple)
            }
        }
        .padding()
        .background(Color(UIColor.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}
