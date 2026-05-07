//
//  factoryButton.swift
//  Empire
//
//  Created by Евгений Черников on 17.01.2025.
//

import Foundation
import UIKit

class FactoryButton {
    
    // центр нижняя кнопка
    public func button (addSub: UIView, text: String ) ->  UIButton {
        let btn = UIButton()
        addSub.addSubview(btn)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.tintColor = .white
        btn.setTitleColor(.white.withAlphaComponent(0.5), for: .highlighted)
        btn.backgroundColor = .darkGrenCollor2
        btn.layer.cornerRadius = 15
        btn.setTitle(text, for: .normal)
        btn.leadingAnchor.constraint(equalTo: addSub.leadingAnchor, constant: 70).isActive = true
        btn.trailingAnchor.constraint(equalTo: addSub.trailingAnchor, constant: -70).isActive = true
        btn.bottomAnchor.constraint(equalTo: addSub.bottomAnchor, constant: -80).isActive = true
        btn.heightAnchor.constraint(equalToConstant: 40).isActive = true
        return btn
    }
    
    // центр нижняя кнопка
    public func button2 (addSub: UIView, text: String ) ->  UIButton {
        let btn = UIButton()
        addSub.addSubview(btn)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.tintColor = .white
        btn.setTitleColor(.white.withAlphaComponent(0.5), for: .highlighted)
        btn.backgroundColor = .darkGrenCollor
        btn.layer.cornerRadius = 15
        btn.setTitle(text, for: .normal)
        btn.leadingAnchor.constraint(equalTo: addSub.leadingAnchor, constant: 70).isActive = true
        btn.trailingAnchor.constraint(equalTo: addSub.trailingAnchor, constant: -70).isActive = true
        btn.heightAnchor.constraint(equalToConstant: 40).isActive = true
        
        
        return btn
    }
    
    
    // без констрейнтов
    public func button3 (addSub: UIView, text: String ) ->  UIButton {
        let btn = UIButton()
        addSub.addSubview(btn)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.tintColor = .white
        btn.backgroundColor = .darkGrenCollor
        btn.layer.cornerRadius = 15
        btn.setTitle(text, for: .normal)
        btn.heightAnchor.constraint(equalToConstant: 40).isActive = true
        
        btn.setTitleColor(.white.withAlphaComponent(0.5), for: .highlighted)

        return btn
    }
    
    
    func buttonBack(addView: UIView, text: String) ->  UIButton  {
        let btn = UIButton()
        
        addView.addSubview(btn)
        
        let image = UIImage(systemName: "chevron.left")?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 20, weight: .regular))
        btn.setImage(image, for: .normal)
        btn.setTitle(text, for: .normal)
        btn.layer.cornerRadius = 15
        btn.tintColor = .darkGrenCollor2
        btn.titleLabel?.font = .systemFont(ofSize: 20)
        btn.backgroundColor = .clear
        btn.setTitleColor(.darkGrenCollor2, for: .normal)

        btn.translatesAutoresizingMaskIntoConstraints = false
        
        btn.heightAnchor.constraint(equalToConstant: 30).isActive = true
        btn.widthAnchor.constraint(equalToConstant: 100).isActive = true
        return btn
    }
   
}
