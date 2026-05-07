//
//  Extention + String.swift
//  Empire
//
//  Created by Евгений Черников on 19.02.2025.
//

import Foundation

extension String {
    func loc() -> String {
        NSLocalizedString(self,
                          tableName: "Localizable",
                          bundle: .main, value: self,
                          comment: self)
    }
}
