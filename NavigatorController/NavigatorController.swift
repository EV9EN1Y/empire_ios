//
//  NavigatorController.swift
//  Empire
//
//  Created by Евгений Черников on 13.01.2025.
//

import Foundation
import UIKit

class BaseViewController: UIViewController {
    
    let factoryLabels2 = FactoryLabels()
    private let factoryUiview = FactoryUiview()
    
    var tapCalendarClouser: (() -> Void)?
    var tapObjectClouser: (() -> Void)?
    var tapPersonClouser: (() -> Void)?
    var tapActionClouser: (() -> Void)?
    
    //Установка состояния перед показом контроллера (скрытие навигационной панели вверху - в данном случае - скрытие кнопки "назад"
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
}


extension BaseViewController {

    public func makeFooter(addView: UIView) -> UIView {
        
        //фон футера
        let backView = UIView()
        addView.addSubview(backView)
        backView.translatesAutoresizingMaskIntoConstraints = false
        backView.backgroundColor = UIColor(named: "darkGrenCollor")
        backView.layer.cornerRadius = 10
        backView.leadingAnchor.constraint(equalTo: addView.leadingAnchor).isActive = true
        backView.trailingAnchor.constraint(equalTo: addView.trailingAnchor).isActive = true
        backView.bottomAnchor.constraint(equalTo: addView.bottomAnchor, constant: 10).isActive = true
        backView.heightAnchor.constraint(equalToConstant: 80).isActive = true
        
        // иконки футера
        let iconCalendar = makeImageView(addView: addView, SystemNameImage: "calendar")
        let iconObject = makeImageView(addView: addView, SystemNameImage: "house")
        let iconPerson = makeImageView(addView: addView, SystemNameImage: "person")
        let iconAction = makeImageView(addView: addView, SystemNameImage: "tablecells.badge.ellipsis")
        
        // стек футера
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        backView.addSubview(stackView)
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        stackView.spacing = 80
        stackView.addArrangedSubview(iconCalendar)
        stackView.addArrangedSubview(iconObject)
        stackView.addArrangedSubview(iconPerson)
        stackView.addArrangedSubview(iconAction)
        stackView.leadingAnchor.constraint(equalTo: backView.leadingAnchor, constant: 40).isActive = true
        stackView.trailingAnchor.constraint(equalTo: backView.trailingAnchor, constant: -40).isActive = true
        stackView.topAnchor.constraint(equalTo: backView.topAnchor, constant: 5).isActive = true
        
        
        // лейблы
        let labelCalend = self.factoryLabels2.labelFutter(addView: backView, iconView: iconCalendar)
            labelCalend.text = "календарь".loc()
            labelCalend.centerXAnchor.constraint(equalTo: iconCalendar.centerXAnchor).isActive = true
        
        let labObject = self.factoryLabels2.labelFutter(addView: backView, iconView: iconObject)
            labObject.text = "объекты".loc()
            labObject.centerXAnchor.constraint(equalTo: iconObject.centerXAnchor).isActive = true
            
        let labperson = self.factoryLabels2.labelFutter(addView: backView, iconView: iconPerson)
            labperson.text = "арендаторы".loc()
            labperson.centerXAnchor.constraint(equalTo: iconPerson.centerXAnchor).isActive = true
            
        let labAction = self.factoryLabels2.labelFutter(addView: backView, iconView: iconAction)
            labAction.text = "события".loc()
            labAction.centerXAnchor.constraint(equalTo: iconAction.centerXAnchor).isActive = true
        
        
        let view1 = factoryUiview.createUIview(addView: backView, addView2: iconCalendar)
        let view2 = factoryUiview.createUIview(addView: backView, addView2: iconObject)
        let view3 = factoryUiview.createUIview(addView: backView, addView2: iconPerson)
        let view4 = factoryUiview.createUIview(addView: backView, addView2: iconAction)
      
        
        // действия
        view1.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapCalendar)))
        
        view2.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapObject)))       
        
        view3.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapPerson)))
        
        view4.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapAction)))
     
        
       return backView
    }

    // действия нажатия на иконки футера
    @objc func tapCalendar() { tapCalendarClouser?() }

    @objc func tapObject()   { tapObjectClouser?() }
    
    @objc func tapPerson()   { tapPersonClouser?() }
    
    @objc func tapAction()   { tapActionClouser?() }
    

    // настройка изображений системных
    public func makeImageView(addView: UIView, SystemNameImage: String) -> UIImageView {
        let image = UIImageView()
        let nameImage = UIImage(systemName: SystemNameImage)
        image.image = nameImage
        image.contentMode = .scaleAspectFill
        image.translatesAutoresizingMaskIntoConstraints = false
        addView.addSubview(image)
        image.tintColor = .white
        image.isUserInteractionEnabled = true
        return image
   }
    
    
    
    
    
}
