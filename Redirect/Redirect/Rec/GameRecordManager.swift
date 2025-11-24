//
//  GameRecordManager.swift
//  Redirect
//
//  Created by Zhao on 2025/11/22.
//

import Foundation

struct GameRecordEntry: Codable {
    let score: Int
    let timestamp: Date
    let formattedDate: String
    
    init(score: Int) {
        self.score = score
        self.timestamp = Date()
        
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        self.formattedDate = formatter.string(from: timestamp)
    }
}

class GameRecordManager {
    
    static let shared = GameRecordManager()
    
    let recordsKey = "MahjongRedirectGameRecords"
    
    func saveRecord(score: Int) {
        var records = fetchRecords()
        let newRecord = GameRecordEntry(score: score)
        records.insert(newRecord, at: 0)
        
        records = Array(records.prefix(50))
        
        if let encoded = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(encoded, forKey: recordsKey)
        }
    }
    
    func fetchRecords() -> [GameRecordEntry] {
        guard let data = UserDefaults.standard.data(forKey: recordsKey),
              let records = try? JSONDecoder().decode([GameRecordEntry].self, from: data) else {
            return []
        }
        return records
    }
    
    func removeRecord(at index: Int) {
        var records = fetchRecords()
        guard index < records.count else { return }
        records.remove(at: index)
        
        if let encoded = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(encoded, forKey: recordsKey)
        }
    }
    
    func clearAllRecords() {
        UserDefaults.standard.removeObject(forKey: recordsKey)
    }
}

