//
//  AddNewTask.swift
//  Assessment-3
//
//  Created by shiva on 12/09/25.
//

import SwiftUI


struct AddTaskView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) var dismiss
    var taskToEdit: TaskEntity?

    @State private var title: String = ""
    @State private var category: Category = .work
    @State private var date: Date = Date()
    @State private var notes: String = ""
    @State private var showTitleError = false
    @State private var showNotesError = false

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [.pink.opacity(0.1), .red.opacity(0.1)], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()
                VStack(alignment: .leading, spacing: 16) {

                    Text("Title")
                        .font(.headline)
                    TextField("Enter task title", text: $title)
                        .padding()
                        .background(Color(UIColor.systemGray6))
                        .cornerRadius(20)
                        .autocorrectionDisabled()
                    if showTitleError && title.isEmpty {
                        Text("Title is required")
                            .foregroundColor(.red)
                            .font(.caption)
                    }

                    Text("Category")
                        .font(.headline)
                        HStack {
                            ForEach(Category.allCases) { cat in
                                Button(action: { category = cat }) {
                                    Image(systemName: cat.icon)
                                        .padding()
                                        .background(cat.color.opacity(category == cat ? 0.9 : 0.1))
                                        .clipShape(Circle())
                                        .foregroundColor(.white)
                                }
                            }
                        }
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Date").font(.headline)
                            DatePicker("", selection: $date, displayedComponents: .date)
                                .labelsHidden()
                        }
                        Spacer()
                        VStack(alignment: .leading) {
                            Text("Time").font(.headline)
                            DatePicker("", selection: $date, displayedComponents: .hourAndMinute)
                                .labelsHidden()
                        }
                    }
                    Text("Description")
                        .font(.headline)
                    TextEditor(text: $notes)
                        .padding(2)
                        .frame(height: 120)
                        .contentMargins(5)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        
                    if showNotesError && notes.isEmpty {
                        Text("Description is required")
                            .foregroundColor(.red)
                            .font(.caption)
                            .autocorrectionDisabled()
                    }

                    Button(action: saveTask) {
                        Text(taskToEdit != nil ? "Update" : "Save")
                            .frame(width: 360 , height: 50)
                            .background(LinearGradient(colors: [.red.opacity(0.1), .pink.opacity(0.3)], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .foregroundColor(.white)
                            .cornerRadius(20)
                            .shadow(radius: 5, x: 2,y: 2)
                    }
                   
                    .padding(.bottom)

                    Spacer()
                }
                .padding()
                .toolbar {
                    ToolbarItem(placement: .navigation) {
                        Text(taskToEdit != nil ? "Edit Task" : "New Task")
                    }
                    ToolbarItem(placement: .topBarLeading) {
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "chevron.left")
                                .foregroundStyle(.black)
                        }
                    }
                }
            }
        }
        .navigationBarBackButtonHidden()
        .onAppear {
            if let task = taskToEdit {
                title = task.wrappedTitle
                notes = task.wrappedNotes
                date = task.wrappedDate
                category = task.wrappedCategory
            }
        }
    }

    private func saveTask() {
        showTitleError = title.isEmpty
        showNotesError = notes.isEmpty
        guard !showTitleError, !showNotesError else { return }

        if let task = taskToEdit {
            task.title = title
            task.notes = notes
            task.date = date
            task.category = category.rawValue
        } else {
            let newTask = TaskEntity(context: viewContext)
            newTask.id = UUID()
            newTask.title = title
            newTask.notes = notes
            newTask.date = date
            newTask.category = category.rawValue
            newTask.isCompleted = false
        }

        PersistenceController.shared.save(context: viewContext)
        dismiss()
    }
}


#Preview{
    AddTaskView()
        
}
