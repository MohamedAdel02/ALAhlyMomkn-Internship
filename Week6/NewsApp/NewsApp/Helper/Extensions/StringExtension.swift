//
//  StringExtension.swift
//  NewsApp
//
//  Created by Mohamed Adel on 21/07/2026.
//

import Foundation

extension String {
    func toDate() -> Date? {
        let formatter = ISO8601DateFormatter()
        return formatter.date(from: self)
    }
}
