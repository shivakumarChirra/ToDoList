//
//  TaskDetailsRow.swift
//  Assessment-3
//
//  Created by shiva on 13/09/25.
//

import SwiftUI

struct TaskDetailView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) var dismiss
    @ObservedObject var task: TaskEntity
    @State private var showEditView = false
    @State private var animateIcon = false

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [.pink.opacity(0.2), .red.opacity(0.2)], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea()
                VStack {
                    ZStack {
                        RoundedRectangle(cornerRadius: 30, style: .circular)
                            .fill(.ultraThinMaterial)
                            .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 10)

                        VStack {
                            Image(systemName: task.wrappedCategory.icon)
                                .resizable()
                                .frame(width: 50, height: 50)
                                .padding()
                                .background(task.wrappedCategory.color)
                                .clipShape(Circle())
                                .foregroundColor(.white.opacity(0.6))
                                VStack(alignment: .leading, spacing: 10){
                                    Text("Task Title : \(task.wrappedTitle)")
                                        .font(.title.bold())
                                        .foregroundColor(.primary)
                                    HStack {
                                        Text("Created Date :")
                                        Image(systemName: "calendar")
                                        Text(task.wrappedDate, style: .date)
                                    }
                                    .font(.headline)
                                    .foregroundColor(.secondary)
                                    
                                    HStack {
                                        Text("Created Time :")
                                        Image(systemName: "clock")
                                        Text(task.wrappedDate, style: .time)
                                    }
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                                }
                                Divider()
                                VStack(alignment: .leading, spacing: 10){
                                    Text("Description")
                                        .font(.headline)
                                        .foregroundColor(.primary)
                                    
                                    Text(task.wrappedNotes)
                                        .font(.body)
                                        .foregroundColor(.secondary)
                                        .multilineTextAlignment(.leading)
                                }
                               
                           Spacer()
                        }.padding(.vertical)
                        Spacer()
                    }
                    .padding(.horizontal,5)
                    .padding(.vertical,100)
                    NavigationLink(destination: AddTaskView(taskToEdit: task), isActive: $showEditView) {
                        EmptyView()
                    }

                   
                    HStack(spacing: 20) {
                        Button {
                            withAnimation {
                                showEditView = true
                            }
                        } label: {
                            Label("Edit", systemImage: "pencil")
                                .frame(width: 140, height: 44)
                                .background(.gray.opacity(0.8))
                                .foregroundColor(.white)
                                .clipShape(Capsule())
                                .shadow(radius: 5)
                        }

                        Button {
                            withAnimation(.easeInOut) {
                                deleteTask()
                            }
                        } label: {
                            Label("Delete", systemImage: "trash")
                                .frame(width: 140, height: 44)
                                .background(.red.opacity(0.9))
                                .foregroundColor(.white)
                                .clipShape(Capsule())
                                .shadow(radius: 5)
                        }
                    }
                    .padding(.top, 10)

                    Spacer()
                }
                .padding(.horizontal,10)
            }
            .navigationTitle("Task Details")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden()
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "chevron.left")
                            
                        }
                        .foregroundColor(.primary)
                    }
                }
            }
        }
    }

    private func deleteTask() {
        viewContext.delete(task)
        PersistenceController.shared.save(context: viewContext)
        dismiss()
    }
}
