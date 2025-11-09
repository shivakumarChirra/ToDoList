//
//  ToDoListViewModelswift.swift
//  Assessment-3
//
//  Created by shiva on 13/09/25.
//

import Foundation

class ToDoListViewModel: ObservableObject {
    
   @Published  var selectedTask: TaskEntity? = nil
   @Published  var isSearching = false
   @Published  var searchText = ""

    
    
}
