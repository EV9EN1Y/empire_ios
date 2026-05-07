//
//  FactoryUiview.swift
//  Empire
//
//  Created by Евгений Черников on 13.01.2025.
//

import Foundation
import UIKit
import SnapKit

class FactoryUiview {
    
    private let factoryLabels = FactoryLabels()
    
    //прозрачные вью на центр обьектов
    public func createUIview(addView: UIView, addView2: UIView) -> UIView {

        let myView = UIView()
        addView.addSubview(myView)
        myView.translatesAutoresizingMaskIntoConstraints = false
        myView.backgroundColor = .clear
        myView.layer.cornerRadius = 0
        myView.widthAnchor.constraint(equalToConstant: 70).isActive = true
        myView.heightAnchor.constraint(equalToConstant: 70).isActive = true
        myView.topAnchor.constraint(equalTo: addView2.topAnchor).isActive = true
        myView.centerXAnchor.constraint(equalTo: addView2.centerXAnchor).isActive = true
        myView.isUserInteractionEnabled = true
        
        return myView
    }
    
    //MARK: фон для дней календаря
    public func createBackView(addView: UIView) -> UIView {
        let myView = UIView()
        addView.addSubview(myView)
        myView.translatesAutoresizingMaskIntoConstraints = false
        myView.backgroundColor = .backCollor
        myView.layer.cornerRadius = 20
        myView.leadingAnchor.constraint(equalTo: addView.leadingAnchor, constant: 3).isActive = true
        myView.trailingAnchor.constraint(equalTo: addView.trailingAnchor, constant: -3).isActive = true
        
        return myView
    }
    
    //MARK: фон для обьектов и арендаторов
                
    public func createBackViewObject(addView: UIView, add2: UIView) -> UIView {
        let myView = UIView()
        addView.addSubview(myView)
        myView.translatesAutoresizingMaskIntoConstraints = false
        myView.backgroundColor = .backCollor
        myView.layer.cornerRadius = 20
        myView.leadingAnchor.constraint(equalTo: addView.leadingAnchor, constant: 2).isActive = true
        myView.trailingAnchor.constraint(equalTo: addView.trailingAnchor, constant: -2).isActive = true
        
        myView.topAnchor.constraint(equalTo: add2.topAnchor, constant: 5).isActive = true
        myView.bottomAnchor.constraint(equalTo: add2.bottomAnchor, constant: -5).isActive = true
        
        return myView
    }
    
    //MARK: фон для новый обьект и новый арендатор
    public func createBackView2(addView: UIView, add2: UIView) -> UIView {
        let myView = UIView()
        addView.addSubview(myView)
        myView.translatesAutoresizingMaskIntoConstraints = false
        myView.backgroundColor = .backCollor
        myView.layer.cornerRadius = 20
        myView.leadingAnchor.constraint(equalTo: addView.leadingAnchor, constant: 5).isActive = true
        myView.trailingAnchor.constraint(equalTo: addView.trailingAnchor, constant: -5).isActive = true
        myView.topAnchor.constraint(equalTo: add2.topAnchor, constant: 110).isActive = true
        return myView
    }
    
    //MARK: фон для новый обьект и новый арендатор
    public func createBackView3(addView: UIView) -> UIView {
        let myView = UIView()
        addView.addSubview(myView)
        myView.translatesAutoresizingMaskIntoConstraints = false
        myView.backgroundColor = .backCollor
        myView.layer.cornerRadius = 20
        myView.leadingAnchor.constraint(equalTo: addView.leadingAnchor, constant: 5).isActive = true
        myView.trailingAnchor.constraint(equalTo: addView.trailingAnchor, constant: -5).isActive = true
        return myView
    }
    
    //MARK: фон для новый обьект и новый арендатор
    public func createBackView33(addView: UIView) -> UIView {
        let myView = UIView()
        addView.addSubview(myView)
        myView.translatesAutoresizingMaskIntoConstraints = false
        myView.backgroundColor = .backCollor
        myView.layer.cornerRadius = 20
        return myView
    }

    
    // карточка тарифа
    public func createViewForCardSubscribe(addView: UIView, addLabel: UILabel, y: CGFloat, leftView: UIView, textTop: String, textDuration: String, textDiscription: String, textPrice: String, textPriceLast: String?) -> UIView {
        let myView = UIView()
        myView.backgroundColor = .white//.backCollor.withAlphaComponent(1)
        myView.layer.cornerRadius = 20
        myView.clipsToBounds = false
        addView.addSubview(myView)
        
        myView.layer.shadowColor = UIColor.black.cgColor
        myView.layer.shadowOffset = CGSize(width: 3, height: 3)
        myView.layer.shadowOpacity = 1
        myView.layer.shadowRadius = 5
        
        myView.snp.makeConstraints { make in
            make.top.equalTo(addLabel.snp.bottomMargin).offset(y)
            make.left.equalTo(addView.snp.left).offset(10)
            make.right.equalTo(addView.snp.right).offset(-10)
            make.height.equalTo(180)
        }
        
        //лейбл labelTOP
        let labelTOP = factoryLabels.labelButton2(addView: myView, collor: .clear, text: textTop, collorText: .viewSubscribe)
        labelTOP.topAnchor.constraint(equalTo: myView.topAnchor, constant: 5).isActive = true
        labelTOP.centerXAnchor.constraint(equalTo: myView.centerXAnchor).isActive = true
        labelTOP.font = .systemFont(ofSize: 24, weight: .bold)
        
        //лейбл Duration
        let Duration = factoryLabels.labelButton2(addView: myView, collor: .clear, text: textDuration, collorText: .black)
        Duration.topAnchor.constraint(equalTo: labelTOP.bottomAnchor, constant: 5).isActive = true
        Duration.leadingAnchor.constraint(equalTo: myView.leadingAnchor, constant: 5).isActive =  true
        Duration.trailingAnchor.constraint(equalTo: myView.trailingAnchor, constant: -5).isActive =  true
        Duration.font = .systemFont(ofSize: 20, weight: .bold)
        Duration.textAlignment = .center
        
        //лейбл Discription
        let Discription = factoryLabels.labelButton2(addView: myView, collor: .clear, text: textDiscription, collorText: .black)
        Discription.topAnchor.constraint(equalTo: Duration.bottomAnchor, constant: 5).isActive = true
        Discription.leadingAnchor.constraint(equalTo: myView.leadingAnchor, constant: 5).isActive =  true
        Discription.trailingAnchor.constraint(equalTo: myView.trailingAnchor, constant: -5).isActive =  true
        Discription.font = .systemFont(ofSize: 16, weight: .regular)
        Discription.textAlignment = .center
        
        //лейбл PriceLast
        let PriceLast = factoryLabels.labelButton2(addView: myView, collor: .clear, text: textPrice, collorText: .black)
        PriceLast.topAnchor.constraint(equalTo: Discription.bottomAnchor, constant: 5).isActive = true
        PriceLast.leadingAnchor.constraint(equalTo: myView.leadingAnchor, constant: 5).isActive =  true
        PriceLast.trailingAnchor.constraint(equalTo: myView.trailingAnchor, constant: -5).isActive =  true
        PriceLast.font = .systemFont(ofSize: 20, weight: .bold)
        PriceLast.textAlignment = .center
        let attributeString = NSMutableAttributedString(string: textPriceLast ?? "")
        attributeString.addAttribute(.strikethroughStyle, value: NSUnderlineStyle.single.rawValue, range: NSMakeRange(0, textPriceLast?.count ?? 0))
        PriceLast.attributedText = attributeString
        
        //лейбл Price
        let Price = factoryLabels.labelButton2(addView: myView, collor: .clear, text: textPrice, collorText: .viewSubscribe)
        Price.topAnchor.constraint(equalTo: PriceLast.bottomAnchor, constant: 5).isActive = true
        Price.leadingAnchor.constraint(equalTo: myView.leadingAnchor, constant: 5).isActive =  true
        Price.trailingAnchor.constraint(equalTo: myView.trailingAnchor, constant: -5).isActive =  true
        Price.font = .systemFont(ofSize: 24, weight: .bold)
        Price.textAlignment = .center
        
        return myView
    }
    
}
