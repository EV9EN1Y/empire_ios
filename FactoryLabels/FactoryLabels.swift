//
//  FactoryLabels.swift
//  Empire
//
//  Created by Евгений Черников on 13.01.2025.
//

import Foundation
import UIKit

class FactoryLabels {
    
    //MARK: ЛЕЙБЛ ЗАГРУЗКИ СТАРТОЙ ЭКРАН
    public func labelLoader(addView: UIView) -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        addView.addSubview(label)
        label.textColor = .white
        label.font = UIFont.systemFont(ofSize: 18, weight: .light)
        label.textAlignment = .center
        label.leadingAnchor.constraint(equalTo: addView.leadingAnchor).isActive = true
        label.trailingAnchor.constraint(equalTo: addView.trailingAnchor).isActive = true
        return label
    }
    
    //MARK: ЛЕЙБЛ ПОД ИКОНКАМИ ФУТЕРА
    public func labelFutter(addView: UIView, iconView: UIView) -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        addView.addSubview(label)
        label.textColor = .white
        label.font = UIFont.systemFont(ofSize: 14, weight: .light)
        label.textAlignment = .center
   //    label.widthAnchor.constraint(equalToConstant: 220).isActive = true
        label.topAnchor.constraint(equalTo: iconView.bottomAnchor, constant: 3).isActive = true
        label.isUserInteractionEnabled = true
        return label
    }
    
    
    //MARK: ЛЕЙБЛ ТОП НА КАЖДОЙ СТРАНИЧКЕ
    public func labelTop (addView: UIView) -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        addView.addSubview(label)
        label.textColor = UIColor(named: "darkGrenCollor")
        label.font = UIFont.systemFont(ofSize: 24, weight: .heavy)
        label.textAlignment = .center
        label.leadingAnchor.constraint(equalTo: addView.leadingAnchor).isActive = true
        label.trailingAnchor.constraint(equalTo: addView.trailingAnchor).isActive = true
        label.topAnchor.constraint(equalTo: addView.topAnchor, constant: 60).isActive = true
        return label
    }
    
    
    //MARK: ЛЕЙБЛ ТОП НА КАЖДОЙ СТРАНИЧКЕ
    public func labelTop2 (addView: UIView) -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        addView.addSubview(label)
        label.textColor = UIColor(named: "darkGrenCollor")
        label.font = UIFont.systemFont(ofSize: 24, weight: .heavy)
        label.textAlignment = .center
   //     label.leadingAnchor.constraint(equalTo: addView.leadingAnchor, constant: x) .isActive = true
       // label.trailingAnchor.constraint(equalTo: addView.trailingAnchor).isActive = true
        label.topAnchor.constraint(equalTo: addView.topAnchor, constant: 60).isActive = true
        return label
    }
    
    //MARK: ЛЕЙБЛ ДЛЯ ЗАГЛАВЛЕНИЯ МЕСЯЦА
    public func labelButton (addView: UIView) -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        addView.addSubview(label)
        label.textColor = .white
        label.backgroundColor = .darkGrenCollor
        label.layer.cornerRadius = 7
        label.clipsToBounds = true
        label.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        label.textAlignment = .center
        label.leadingAnchor.constraint(equalTo: addView.leadingAnchor, constant: 60).isActive = true
        label.trailingAnchor.constraint(equalTo: addView.trailingAnchor, constant: -60).isActive = true
   //     label.heightAnchor.constraint(equalToConstant: 40).isActive = true
        
        return label
    }
    
    //MARK: ЛЕЙБЛ = ДНИ НЕДЕЛИ КАЛЕНДАРЯ
    public func createDaysWeek(addView: UIView, size: CGFloat, text: String) -> UILabel {
        let myView = UILabel()
        addView.addSubview(myView)
        myView.translatesAutoresizingMaskIntoConstraints = false
        myView.backgroundColor = .darkGrenCollor
        myView.layer.cornerRadius = 10
        myView.clipsToBounds = true
   //     myView.widthAnchor.constraint(equalToConstant: size).isActive = true
        myView.heightAnchor.constraint(equalToConstant: size).isActive = true
        myView.textColor = .white
        myView.text = text
        myView.textAlignment = .center
        return myView
    }
    
    
    //MARK: ЛЕЙБЛ = ДНИ ЧИСЛА КАЛЕНДАРЯ
    public func createDaysMounht(addView: UIView, size: CGFloat, text: String) -> UILabel {
        let myView = UILabel()
        addView.addSubview(myView)
        myView.translatesAutoresizingMaskIntoConstraints = false
        myView.backgroundColor = .white
        myView.layer.cornerRadius = 10
        myView.clipsToBounds = true
    //    myView.widthAnchor.constraint(equalToConstant: size).isActive = true
        myView.heightAnchor.constraint(equalToConstant: size).isActive = true
        myView.textColor = .black
        myView.text = text
        myView.textAlignment = .center
        myView.layer.borderWidth = 0.5
        myView.layer.borderColor = UIColor.black.cgColor
        myView.numberOfLines = 2
      
        
        return myView
    }
    
    //MARK: ЛЕЙБЛ без констрейнтов
    public func labelButton2 (addView: UIView, collor: UIColor, text: String, collorText: UIColor) -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        addView.addSubview(label)
        label.textColor = collorText
        label.backgroundColor = collor
        label.layer.cornerRadius = 4
        label.clipsToBounds = true
        label.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        label.textAlignment = .left
        label.text = text
        label.numberOfLines = 0
        return label
    }
    
    
    //MARK: ЛЕЙБЛ СПИСОК НА НОВЫЙ ОБЪЕКТ И НОВ АРЕНДАТОР
    public func labelParametrs (addView: UIView, text1: String) -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        addView.addSubview(label)
        label.textColor = UIColor(named: "darkGrenCollor")
        label.font = UIFont.systemFont(ofSize: 21, weight: .heavy)
        label.textAlignment = .left
        label.leadingAnchor.constraint(equalTo: addView.leadingAnchor, constant: 30).isActive = true
        label.widthAnchor.constraint(equalToConstant: 280).isActive = true
        label.text = text1
        label.numberOfLines = 2
        
        return label
    }
    
    //MARK: ЛЕЙБЛ СПИСОК НА НОВЫЙ ОБЪЕКТ И НОВ АРЕНДАТОР
    public func labelParametrs2 (addView: UIView, text1: String) -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        addView.addSubview(label)
        label.textColor = UIColor(named: "darkGrenCollor")
        label.font = UIFont.systemFont(ofSize: 21, weight: .heavy)
        label.textAlignment = .left
        label.leadingAnchor.constraint(equalTo: addView.leadingAnchor, constant: 5).isActive = true
        label.widthAnchor.constraint(equalToConstant: 280).isActive = true
        label.text = text1
        label.numberOfLines = 2
        
        return label
    }
    
    //MARK: ЛЕЙБЛ СПИСОК НА control payment
    public func labelParametrsControl (addView: UIView, text1: String, wight: CGFloat) -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        addView.addSubview(label)
        label.textColor = .black
        label.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        label.textAlignment = .left
        label.leadingAnchor.constraint(equalTo: addView.leadingAnchor, constant: 10).isActive = true
        label.widthAnchor.constraint(equalToConstant: wight).isActive = true
        label.text = text1
        label.numberOfLines = 2
        
        return label
    }
    
    
    //MARK: ЛЕЙБЛ НАСТРАИВАЕМЫЙ
    public func labelTop2 (addView: UIView, topY: CGFloat, collor:  UIColor, size: CGFloat, back: UIColor, txt: String) -> UILabel {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        addView.addSubview(label)
        label.textColor = collor
        label.font = UIFont.systemFont(ofSize: size, weight: .heavy)
        label.textAlignment = .center
        label.topAnchor.constraint(equalTo: addView.topAnchor, constant: topY).isActive = true
        label.backgroundColor = back
        label.text = txt
        return label
    }
    
    //MARK: поля для настрйоки нового объекта БЕЗ КОНСТРЕЙНТОВ БОКОВЫХ
    public func make22(addView: UIView, text: String, height: CGFloat) -> UILabel {
        
        let textView = UILabel()
        textView.font = .systemFont(ofSize: 16, weight: .regular)
        textView.textColor = .black
        textView.textAlignment = .left
        textView.layer.cornerRadius = 5
        textView.clipsToBounds = true
        textView.translatesAutoresizingMaskIntoConstraints = false
        addView.addSubview(textView)
        textView.backgroundColor = UIColor.white
        textView.text = text
        textView.isUserInteractionEnabled = true
 
        textView.heightAnchor.constraint(equalToConstant: height).isActive = true
        return textView
    }

    
    
}



