//
//  ContentView.swift
//  Assessment-3
//
//  Created by shiva on 12/09/25.
//
import SwiftUI
import CoreData

struct TodoListView: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(sortDescriptors: [NSSortDescriptor(keyPath: \TaskEntity.date, ascending: true)],animation: .bouncy)
    private var tasks: FetchedResults<TaskEntity>
    
    @StateObject var viewModel: ToDoListViewModel = ToDoListViewModel()
    
    var filteredTasks: [TaskEntity] {
        if viewModel.searchText.isEmpty {
            return tasks.map { $0 }
        } else {
            let searchLowercased = viewModel.searchText.lowercased()
            let matching = tasks.filter { $0.wrappedTitle.lowercased().contains(searchLowercased) }
            return matching
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [.red.opacity(0.1), .red.opacity(0.1)], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()
                VStack(spacing: 0) {
                   
                    if viewModel.isSearching {
                        HStack {
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.gray)
                                TextField("Search tasks...", text: $viewModel.searchText)
                                    .textFieldStyle(PlainTextFieldStyle())
                                    .foregroundColor(.black)
                                    .autocorrectionDisabled()
                                if !viewModel.searchText.isEmpty {
                                    Button(action: {
                                        viewModel.searchText = ""
                                    }) {
                                        Image(systemName: "xmark.circle.fill")
                                            .foregroundColor(.gray)
                                    }
                                }
                            }
                            .padding(8)
                            .background(Color(.systemGray5))
                            .clipShape(Capsule())

                            Button(action: {
                                withAnimation {
                                    viewModel.isSearching = false
                                    viewModel.searchText = ""
                                }
                            }) {
                                Text("Cancel")
                                    .foregroundColor(.red)
                            }
                            .transition(.move(edge: .trailing))
                        }
                        .padding(.horizontal)
                        .padding(.top, 10)
                    }

                    ScrollView {
                        LazyVStack(spacing: 10) {
                            let completed = filteredTasks.filter { $0.isCompleted }
                            if !completed.isEmpty {
                                Text("Completed")
                                    .font(.headline)
                                    .padding(.top)
                                ForEach(completed) { task in
                                    TaskRowView(task: task) {
                                        withAnimation {
                                            task.isCompleted.toggle()
                                            PersistenceController.shared.save(context: viewContext)
                                        }
                                    }
                                    .opacity(0.5)
                                }
                            }
                            Text("Pending")
                                .font(.headline)
                                .padding(.top)
                            ForEach(filteredTasks) { task in
                                
                                if !task.isCompleted {
                                    NavigationLink(destination: TaskDetailView(task: task)) {
                                        TaskRowView(task: task) {
                                            withAnimation {
                                                task.isCompleted.toggle()
                                                PersistenceController.shared.save(context: viewContext)
                                            }
                                        }
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                }
                            }

                            
                        }
                        .padding(.top)
                    }

                    Spacer()

                    NavigationLink(destination: AddTaskView()) {
                        VStack {
                            Image(systemName: "plus.app")
                                .resizable()
                                .frame(width: 28, height: 28)
                            Text("New Task")
                        }
                        .frame(width: 150, height: 60)
                        .foregroundColor(.black.opacity(0.6))
                        .cornerRadius(25)
                        
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigation) {
                    Text("My Notes")
                        .font(.system(size: 30, weight: .bold, design: .serif))
                        .foregroundStyle(.black)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        withAnimation {
                            viewModel.isSearching.toggle()
                        }
                    } label: {
                        Image(systemName: "magnifyingglass")
                            .resizable()
                            .frame(width: 20, height: 20)
                          
                            .foregroundColor(.gray)
                            
                    }
                    
                }
            }
        }
        .navigationBarBackButtonHidden()
    }
}
#Preview{
    TodoListView()
}
