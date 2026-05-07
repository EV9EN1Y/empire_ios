//
//  ActionCellVC.swift
//  Empire
//
//  Created by Евгений Черников on 14.01.2025.
//

import UIKit

class ActionCellVC: UITableViewCell, UITextViewDelegate {

    private let baseViewController = BaseViewController()
    private let factoryLabels = FactoryLabels()
    private let factoryUiview = FactoryUiview()
    private let factoryTextView = FactoryTextView()
    
    private let changeCollorTextOfTap = ChangeCollorTextOfTap()
    
    var labelObject = UILabel()
    var summRent = UILabel()
    var summComun = UILabel()
    
    var labelNotes2 = UILabel()
  
    var note = UILabel()
    
    var labelNotes = UILabel()
    var imageV1 = UIImageView()
    var imageV2 = UIImageView()
    var imageV3 = UIImageView()
    var buttonDelete = UIButton()
    var mainView = UIView()
    var view2  = UIView()
    
    
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        allFunc()
        hideKeyBoard()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func allFunc() {
        //главные 2 вью
        mainView = factoryUiview.createBackViewObject(addView: contentView, add2: contentView)
        mainView.backgroundColor = .white
        contentView.backgroundColor = .white
        view2 = factoryUiview.createBackViewObject(addView: contentView, add2: mainView)
        view2.backgroundColor = .darkGrenCollor
        
        changeCollorTextOfTap.setShadow(view: view2)
        
        //лейбл обьект
        labelObject = factoryLabels.labelButton2(addView: contentView, collor: .nameObjectCollor, text: " Объект №".loc() + "" + "", collorText: .black)
        labelObject.topAnchor.constraint(equalTo: view2.topAnchor, constant: 5).isActive = true
        labelObject.leadingAnchor.constraint(equalTo: view2.leadingAnchor, constant: 10).isActive = true
        labelObject.font = .monospacedDigitSystemFont(ofSize: 16, weight: .black)
        

        
        
        //лейбл Оплата Аренды
        labelNotes = factoryLabels.labelButton2(addView: contentView, collor: .white.withAlphaComponent(0.7), text: " Оплата Аренды 28.03.25 через 10 дней ", collorText: .black)
        labelNotes.topAnchor.constraint(equalTo: labelObject.bottomAnchor, constant: 15).isActive = true
        labelNotes.leadingAnchor.constraint(equalTo: view2.leadingAnchor, constant: 10).isActive = true
        labelNotes.trailingAnchor.constraint(equalTo: view2.trailingAnchor, constant: -10).isActive = true
        labelNotes.heightAnchor.constraint(equalToConstant: 35).isActive = true
        labelNotes.numberOfLines = 1
        labelNotes.font = .monospacedDigitSystemFont(ofSize: 14, weight: .medium)

        //лейбл Оплата ЖКХ
        labelNotes2 = factoryLabels.labelButton2(addView: contentView, collor: .white.withAlphaComponent(0.7), text: " Оплата ЖКХ 25.03.25 через 7 дней ", collorText: .black)
        labelNotes2.topAnchor.constraint(equalTo: labelNotes.bottomAnchor, constant: 15).isActive = true
        labelNotes2.leadingAnchor.constraint(equalTo: view2.leadingAnchor, constant: 10).isActive = true
        labelNotes2.trailingAnchor.constraint(equalTo: view2.trailingAnchor, constant: -10).isActive = true
        labelNotes2.heightAnchor.constraint(equalToConstant: 35).isActive = true
        labelNotes2.numberOfLines = 1
        labelNotes2.font = .monospacedDigitSystemFont(ofSize: 14, weight: .medium)
        
        // summrent label
        let summRent1 = factoryLabels.labelButton2(addView: contentView, collor: .clear, text: "Аренда:".loc(), collorText: .white)
        summRent1.topAnchor.constraint(equalTo: labelNotes2.bottomAnchor, constant: 15).isActive = true
        summRent1.leadingAnchor.constraint(equalTo: view2.leadingAnchor, constant: 10).isActive = true
        summRent1.widthAnchor.constraint(equalToConstant: 80).isActive = true
        
        // summrent value
        summRent = factoryLabels.labelButton2(addView: contentView, collor: .clear, text: "р".loc(), collorText: .white)
        summRent.topAnchor.constraint(equalTo: labelNotes2.bottomAnchor, constant: 15).isActive = true
        summRent.leadingAnchor.constraint(equalTo: summRent1.leadingAnchor, constant: 0).isActive = true
        summRent.widthAnchor.constraint(equalToConstant: 140).isActive = true
        
        
        // summcomun label
        let summComun1 = factoryLabels.labelButton2(addView: contentView, collor: .clear, text: "ЖКХ:".loc(), collorText: .white)
        summComun1.topAnchor.constraint(equalTo: labelNotes2.bottomAnchor, constant: 15).isActive = true
        summComun1.leadingAnchor.constraint(equalTo: summRent1.trailingAnchor, constant: 100).isActive = true
        summComun1.widthAnchor.constraint(equalToConstant: 55).isActive = true
        
        // summcomun value
        summComun = factoryLabels.labelButton2(addView: contentView, collor: .clear, text: "ЖКХ:".loc(), collorText: .white)
        summComun.topAnchor.constraint(equalTo: labelNotes2.bottomAnchor, constant: 15).isActive = true
        summComun.leadingAnchor.constraint(equalTo: summComun1.leadingAnchor, constant: 0).isActive = true
        summComun.trailingAnchor.constraint(equalTo: view2.trailingAnchor, constant: -5).isActive = true
        
        
        //заметка
        note = factoryLabels.labelButton2(addView: contentView, collor: .white.withAlphaComponent(1), text: " Заметка ".loc(), collorText: .black)
        note.topAnchor.constraint(equalTo: summComun.bottomAnchor, constant: 10).isActive = true
        note.leadingAnchor.constraint(equalTo: view2.leadingAnchor, constant: 10).isActive = true
        note.trailingAnchor.constraint(equalTo: view2.trailingAnchor, constant: -10).isActive = true
        note.numberOfLines = 0
        note.font = .monospacedDigitSystemFont(ofSize: 18, weight: .medium)
        note.bottomAnchor.constraint(equalTo: view2.bottomAnchor, constant: -10).isActive = true
        note.isUserInteractionEnabled = false
        
        
//        
//        //MARK: картинка 1
//        let image1 = UIImage(named: "im1")
//        self.imageV1.image = image1  // из кор дата
//        imageV1.layer.cornerRadius = 15
//        imageV1.clipsToBounds = true
//        imageV1.heightAnchor.constraint(equalToConstant: 100).isActive = true
//        imageV1.isUserInteractionEnabled = true
//        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(imageV1Tap(_:)))
//        imageV1.addGestureRecognizer(tapGesture)
//        
//        //MARK: картинка 2
//        let image2 = UIImage(named: "im2")
//        self.imageV2.image = image2  // из кор дата
//        imageV2.layer.cornerRadius = 15
//        imageV2.clipsToBounds = true
//        imageV2.heightAnchor.constraint(equalToConstant: 100).isActive = true
//        imageV2.isUserInteractionEnabled = true
//        let tapGesture2 = UITapGestureRecognizer(target: self, action: #selector(imageV1Tap(_:)))
//        imageV2.addGestureRecognizer(tapGesture2)
//        
//        //MARK: картинка 3
//        let image3 = UIImage(named: "im3")
//        self.imageV3.image = image3  // из кор дата
//        imageV3.layer.cornerRadius = 15
//        imageV3.clipsToBounds = true
//        imageV2.heightAnchor.constraint(equalToConstant: 100).isActive = true
//        imageV3.isUserInteractionEnabled = true
//        let tapGesture3 = UITapGestureRecognizer(target: self, action: #selector(imageV1Tap(_:)))
//        imageV3.addGestureRecognizer(tapGesture3)
//        
//        //MARK: stackView для фото
//        let myStack = UIStackView()
//        contentView.addSubview(myStack)
//        myStack.translatesAutoresizingMaskIntoConstraints = false
//        myStack.topAnchor.constraint(equalTo: note.bottomAnchor, constant: 20).isActive = true
//        myStack.bottomAnchor.constraint(equalTo: view2.bottomAnchor, constant: -20).isActive = true
//        myStack.leadingAnchor.constraint(equalTo: view2.leadingAnchor, constant: 10).isActive = true
//        myStack.trailingAnchor.constraint(equalTo: view2.trailingAnchor, constant: -10).isActive = true
//        myStack.addArrangedSubview(imageV1)
//        myStack.addArrangedSubview(imageV2)
//        myStack.addArrangedSubview(imageV3)
//        myStack.axis = .horizontal
//        myStack.distribution = .fillEqually
//        myStack.spacing = 10
    }
    
    
//    //MARK: жест нажатия на фото
//    @objc private func imageV1Tap(_ sender: UITapGestureRecognizer) {
//        guard let imageView = sender.view as? UIImageView, let image = imageView.image else { return }
//        
//        //  представление для увеличенного изображения
//        let fullScreenView = UIView()
//        fullScreenView.backgroundColor = UIColor.black.withAlphaComponent(0.7)
//        fullScreenView.isUserInteractionEnabled = true
//        
//        let fullScreenImageView = UIImageView(image: image)
//        fullScreenImageView.contentMode = .scaleAspectFit
//        fullScreenImageView.isUserInteractionEnabled = true
//        fullScreenImageView.translatesAutoresizingMaskIntoConstraints = false // Важно!
//        
//        //  жест увеличения
//        let pinchGesture = UIPinchGestureRecognizer(target: self, action: #selector(handlePinchGesture(_:)))
//        fullScreenImageView.addGestureRecognizer(pinchGesture)
//        
//        // для перемещения + ограничения
//        let panGesture = UIPanGestureRecognizer(target: self, action: #selector(handlePanGesture(_:)))
//        fullScreenImageView.addGestureRecognizer(panGesture)
//        
//        
//        //  жест для закрытия
//        let tapToDismiss = UITapGestureRecognizer(target: self, action: #selector(dismissFullScreenImage(_:)))
//        tapToDismiss.numberOfTapsRequired = 1 //  количество тапов
//        fullScreenView.addGestureRecognizer(tapToDismiss)
//        
//        
//        fullScreenView.addSubview(fullScreenImageView)
//        NSLayoutConstraint.activate([
//            fullScreenImageView.topAnchor.constraint(equalTo: fullScreenView.topAnchor),
//            fullScreenImageView.bottomAnchor.constraint(equalTo: fullScreenView.bottomAnchor),
//            fullScreenImageView.leadingAnchor.constraint(equalTo: fullScreenView.leadingAnchor),
//            fullScreenImageView.trailingAnchor.constraint(equalTo: fullScreenView.trailingAnchor)
//        ])
//        
//        //  доступ к окну корректно для iOS 15+
//        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
//           let rootViewController = windowScene.windows.first?.rootViewController {
//            fullScreenView.frame = rootViewController.view.bounds
//            rootViewController.view.addSubview(fullScreenView)
//        }
//    }
//    
//    
//    //MARK: для перемещения + ограничения
//    @objc private func handlePinchGesture(_ gesture: UIPinchGestureRecognizer) {
//        guard let imageView = gesture.view as? UIImageView else { return }
//        imageView.transform = imageView.transform.scaledBy(x: gesture.scale, y: gesture.scale)
//        gesture.scale = 1
//    }
//    
//    //MARK:  жест для закрытия
//    @objc private func dismissFullScreenImage(_ sender: UITapGestureRecognizer) {
//        sender.view?.removeFromSuperview()
//    }
//    
//    //MARK: для перемещения + ограничения
//    @objc private func handlePanGesture(_ gesture: UIPanGestureRecognizer) {
//        guard let imageView = gesture.view as? UIImageView else { return }
//        
//        let translation = gesture.translation(in: imageView.superview)
//        let newX = imageView.center.x + translation.x
//        let newY = imageView.center.y + translation.y
//        
//        // Ограничение перемещение, чтобы изображение не выходило за пределы экрана
//        let maxX = imageView.superview!.bounds.maxX - imageView.frame.width / 100
//        let maxY = imageView.superview!.bounds.maxY - imageView.frame.height / 100
//        let minX = imageView.superview!.bounds.minX + imageView.frame.width / 100
//        let minY = imageView.superview!.bounds.minY + imageView.frame.height / 100
//        
//        imageView.center = CGPoint(x: min(max(newX, minX), maxX), y: min(max(newY, minY), maxY))
//        
//        gesture.setTranslation(.zero, in: imageView.superview)
//    }
//
}


extension ActionCellVC {
    // MARK: -  жест нажатие для скрытия клавиатуры (при нажатии на любое место экрана)
    func hideKeyBoard() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        tapGesture.cancelsTouchesInView = false
        contentView.addGestureRecognizer(tapGesture)
    }
    
    @objc func hideKeyboard() {
        UIView.animate(withDuration: 0.6 ) {
            self.contentView.endEditing(true)
        }
    }
}
