//
//  changeCollorTextOfTap.swift
//  Empire
//
//  Created by Евгений Черников on 05.02.2025.
//

import Foundation
import UIKit

class ChangeCollorTextOfTap {
    
    public func changeCollorTextOfTap(textView: UILabel, text1: String, collor1: UIColor, text2: String, collor2: UIColor) {
        
        if textView.text == text1 {
            textView.backgroundColor = collor1
            textView.text = text2
        } else {
            textView.text = text1
            textView.backgroundColor = collor2
        }
    }
    
    public func changeCollorTextOfTap2(textView: UILabel, text1: String, collor1: UIColor, text2: String, collor2: UIColor) {
        
        if textView.text == text1 {
            textView.backgroundColor = collor1
           //textView.text = text2
        } else {
           //textView.text = text1
            textView.backgroundColor = collor2
        }
    }
    
    func setShadow(view: UIView) {
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOffset = CGSize(width: 0, height: 5)
        view.layer.shadowOpacity = 0.5
        view.layer.shadowRadius = 4
    }
    
    
}
