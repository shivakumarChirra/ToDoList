//
//  TaskEntity+CoreDataProperties.swift
//  Assessment-3
//
//  Created by shiva on 13/09/25.
//
//

import Foundation
import CoreData


extension TaskEntity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<TaskEntity> {
        return NSFetchRequest<TaskEntity>(entityName: "TaskEntity")
    }

    @NSManaged public var id: UUID?
    @NSManaged public var title: String?
    @NSManaged public var notes: String?
    @NSManaged public var date: Date?
    @NSManaged public var category: String?
    @NSManaged public var isCompleted: Bool

}

extension TaskEntity : Identifiable {

}
extension TaskEntity {
    var wrappedTitle: String {
        title ?? "Untitled"
    }
    var wrappedNotes: String {
        notes ?? ""
    }
    var wrappedCategory: Category {
        get {
            Category(rawValue: category ?? "") ?? .home
        }
        set {
            category = newValue.rawValue
        }
    }

    var wrappedDate: Date {
        date ?? Date()
    }
}
