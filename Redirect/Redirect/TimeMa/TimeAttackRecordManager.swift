//
//  TimeAttackRecordManager.swift
//  Redirect
//
//  Created by Zhao on 2025/11/22.
//

import Foundation

struct TimeAttackRecord: Codable {
    let score: Int
    let duration: Int
    let timestamp: Date
    let formattedDate: String
    
    init(score: Int, duration: Int) {
        self.score = score
        self.duration = duration
        self.timestamp = Date()
        
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        self.formattedDate = formatter.string(from: timestamp)
    }
}

class TimeAttackRecordManager {
    
    static let shared = TimeAttackRecordManager()
    
    func recordsKey(for duration: Int) -> String {
        return "TimeAttackRecords_\(duration)s"
    }
    
    func saveRecord(score: Int, duration: Int) {
        var records = fetchRecords(for: duration)
        let newRecord = TimeAttackRecord(score: score, duration: duration)
        records.insert(newRecord, at: 0)
        
        records = Array(records.prefix(50))
        
        if let encoded = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(encoded, forKey: recordsKey(for: duration))
        }
    }
    
    func fetchRecords(for duration: Int) -> [TimeAttackRecord] {
        guard let data = UserDefaults.standard.data(forKey: recordsKey(for: duration)),
              let records = try? JSONDecoder().decode([TimeAttackRecord].self, from: data) else {
            return []
        }
        return records.sorted { $0.score > $1.score }
    }
    
    func removeRecord(at index: Int, duration: Int) {
        var records = fetchRecords(for: duration)
        guard index < records.count else { return }
        records.remove(at: index)
        
        if let encoded = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(encoded, forKey: recordsKey(for: duration))
        }
    }
    
    func clearAllRecords(for duration: Int) {
        UserDefaults.standard.removeObject(forKey: recordsKey(for: duration))
    }
    
    func getTopScore(for duration: Int) -> Int {
        let records = fetchRecords(for: duration)
        return records.first?.score ?? 0
    }
}

