//
//  FactoryAnmatet.swift
//  Empire
//
//  Created by Евгений Черников on 08.02.2025.
//

import UIKit
import SnapKit

class FactoryAnmatet {
    
    func animatedButton(btn: UIButton)  {
        
        let longPressGesture = UILongPressGestureRecognizer(target: self, action: #selector(handleLongPress(_:)))
        longPressGesture.minimumPressDuration = 0.05
        btn.addGestureRecognizer(longPressGesture)
        
    }
    @objc func handleLongPress(_ gesture: UILongPressGestureRecognizer) {
        guard let button = gesture.view as? UIButton else { return }
        
        if gesture.state == .began {
            button.backgroundColor = .darkGrenCollor.withAlphaComponent(0.5)
        } else if gesture.state == .ended || gesture.state == .cancelled {
            button.backgroundColor = .darkGrenCollor
        }
    }
    
    func animatedView(view: UIView) {
        UIView.animate(withDuration: 0.2,
                       delay: 0,
                       usingSpringWithDamping: 0.9,
                       initialSpringVelocity: 1,
                       animations: {
            view.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
        }) { _ in
            UIView.animate(withDuration: 0.2) {
                view.transform = CGAffineTransform.identity
            }
        }
    }
 
    
    
    
    
    
    
}
