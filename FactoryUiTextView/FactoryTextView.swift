//
//  FactoryTextView.swift
//  Empire
//
//  Created by Евгений Черников on 03.02.2025.
//

import Foundation
import UIKit

class FactoryTextView {
    
    //MARK: поля для настрйоки нового объекта
    public func make(addView: UIView, text: String, height: CGFloat  ,labelY: UILabel, label2: UILabel, lines: Int) -> UITextView {
        
        let textView = UITextView()
        textView.font = .systemFont(ofSize: 16, weight: .regular)
        textView.textColor = .black
        textView.textAlignment = .left
        textView.textContainer.maximumNumberOfLines = lines
        textView.layer.cornerRadius = 5
        textView.clipsToBounds = true
        textView.translatesAutoresizingMaskIntoConstraints = false
        addView.addSubview(textView)
        textView.centerYAnchor.constraint(equalTo: labelY.centerYAnchor).isActive = true
        textView.leadingAnchor.constraint(equalTo: label2.leadingAnchor, constant: 125).isActive = true
        textView.heightAnchor.constraint(equalToConstant: height).isActive = true
        textView.trailingAnchor.constraint(equalTo: addView.trailingAnchor, constant: -5).isActive = true
        textView.backgroundColor = UIColor.white
        textView.text = text

        return textView
    }
    
    //MARK: поля для настрйоки нового объекта БЕЗ КОНСТРЕЙНТОВ БОКОВЫХ
    public func make2(addView: UIView, text: String, height: CGFloat, lines: Int) -> UITextView {
        
        let textView = UITextView()
        textView.font = .systemFont(ofSize: 16, weight: .regular)
        textView.textColor = .black
        textView.textAlignment = .left
        textView.textContainer.maximumNumberOfLines = lines
        textView.layer.cornerRadius = 5
        textView.clipsToBounds = true
        textView.translatesAutoresizingMaskIntoConstraints = false
        addView.addSubview(textView)
        textView.backgroundColor = UIColor.white
        textView.text = text
        
       
        textView.heightAnchor.constraint(equalToConstant: height).isActive = true
        return textView
    }
    
//    //MARK: поля для настрйоки нового объекта БЕЗ КОНСТРЕЙНТОВ БОКОВЫХ и без высоты
//    public func make3(addView: UIView, text: String, lines: Int) -> UITextView {
//        
//        let textView = UITextView()
//        textView.font = .systemFont(ofSize: 16, weight: .regular)
//        textView.textColor = .black
//        textView.textAlignment = .left
//        textView.textContainer.maximumNumberOfLines = lines
//        textView.layer.cornerRadius = 5
//        textView.clipsToBounds = true
//        textView.translatesAutoresizingMaskIntoConstraints = false
//        addView.addSubview(textView)
//        textView.backgroundColor = UIColor.white
//        textView.text = text
//        
//       
//     
//        return textView
//    }
//    
}
