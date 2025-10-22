//
//  Item.swift
//  Misfortune cookie
//
//  Created by Vivianna Razon on 5/18/25.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
