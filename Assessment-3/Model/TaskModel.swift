//
//  TaskModel.swift
//  Assessment-3
//
//  Created by shiva on 12/09/25.
//

import SwiftUI

struct Task: Identifiable, Equatable {
    let id = UUID()
    var title: String
    var category: Category
    var date: Date
    var notes: String
    var isCompleted: Bool = false
}

enum Category: String, CaseIterable, Identifiable {
    var id: String {
        self.rawValue
    }

    case work, health, personal, home, social
    
    var icon: String {
        switch self {
        case .work:
            return "briefcase.fill"
        case .health:
            return "heart.fill"
        case .personal:
            return "person.crop.circle.fill"
        case .home:
            return "house.fill"
        case .social:
            return "bubble.left.and.bubble.right.fill"
        }
    }

    var color: Color {
        switch self {
        case .work:
            return Color(red: 0.20, green: 0.65, blue: 0.80)
        case .health:
            return Color(red: 0.25, green: 0.70, blue: 0.40)
        case .personal:
            return Color(red: 0.90, green: 0.45, blue: 0.65)
        case .home:
            return Color(red: 0.90, green: 0.70, blue: 0.40)
        case .social:
            return Color(red: 0.60, green: 0.45, blue: 0.95)
        }
    }

    

}
