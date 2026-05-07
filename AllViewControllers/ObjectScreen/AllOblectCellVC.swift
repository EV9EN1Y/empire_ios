//
//  AllOblectCellVC.swift
//  Empire
//
//  Created by Евгений Черников on 12.01.2025.
//

import SnapKit
import UIKit

class AllOblectCellVC: UITableViewCell {
    
    private let baseViewController = BaseViewController()
    private let factoryLabels = FactoryLabels()
    private let factoryUiview = FactoryUiview()
    private let changeCollorTextOfTap = ChangeCollorTextOfTap()
    private let manager = ManagerCoreData.shared // менеджер имеет доступ ко  всем данныем
    var objectData: DataObjects?
    
 //   var indexPatch = Int()
    
    var labelObject = UILabel()
    var labelAddress = UILabel()
    var labelNotes = UILabel()
    
    var imageV1 = UIImageView()
    var imageV2 = UIImageView()
    var imageV3 = UIImageView()
    
    var buttonDelete = UIButton()
    var mainView = UIView()
    var view2  = UIView()
    
    var arrayPhoto = [Data]()
    private let scrollPhoto = UIScrollView()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
    //    arrayPhoto = self.manager.dataObjectM[indexPatch].photoObject ?? []
        allFunc()
        self.settingScrollSlider()
        
        DispatchQueue.main.async {
            self.settingScrollSlider()
        }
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
      //  view2.heightAnchor.constraint(equalToConstant: 240).isActive = true
        changeCollorTextOfTap.setShadow(view: view2)
        
        //лейбл обьект
        labelObject = factoryLabels.labelButton2(addView: contentView, collor: .yellowContolField, text: " Объект № ", collorText: .black)
        labelObject.topAnchor.constraint(equalTo: view2.topAnchor, constant: 10).isActive = true
        labelObject.leadingAnchor.constraint(equalTo: view2.leadingAnchor, constant: 10).isActive = true
      //  labelObject.trailingAnchor.constraint(equalTo: view2.trailingAnchor, constant: -10).isActive = true
        labelObject.font = .systemFont(ofSize: 20, weight: .bold)
        
        //лейбл адресс
        labelAddress = factoryLabels.labelButton2(addView: contentView, collor: .clear, text: "ул. Западный обход 3, корпус 1 \nкв № 6, 5 этаж, 2х комнатная", collorText: .black)
        labelAddress.topAnchor.constraint(equalTo: labelObject.bottomAnchor, constant: 5).isActive = true
        labelAddress.leadingAnchor.constraint(equalTo: view2.leadingAnchor, constant: 100).isActive = true
        labelAddress.trailingAnchor.constraint(equalTo: view2.trailingAnchor, constant: -10).isActive = true
        labelAddress.backgroundColor = .backCollor.withAlphaComponent(0.8)
        
        //лейбл заметка
        labelNotes = factoryLabels.labelButton2(addView: contentView, collor: .backCollor.withAlphaComponent(0.8), text: " Скоро нужно менять плиту! ", collorText:  .black)
        labelNotes.topAnchor.constraint(equalTo: labelAddress.bottomAnchor, constant: 5).isActive = true
        labelNotes.leadingAnchor.constraint(equalTo: view2.leadingAnchor, constant: 100).isActive = true
        labelNotes.trailingAnchor.constraint(equalTo: view2.trailingAnchor, constant: -10).isActive = true
        labelNotes.bottomAnchor.constraint(equalTo: view2.bottomAnchor, constant: -140).isActive = true
        
        // лейблы простые
        let adressLabel = factoryLabels.labelButton2(addView: contentView, collor: .clear, text: "Адресс:".loc(), collorText: .white)
        adressLabel.centerYAnchor.constraint(equalTo: labelAddress.centerYAnchor).isActive = true
        adressLabel.leadingAnchor.constraint(equalTo: view2.leadingAnchor, constant: 5).isActive = true
        adressLabel.trailingAnchor.constraint(equalTo: labelAddress.leadingAnchor, constant: -5).isActive = true
        
        let noteLabel = factoryLabels.labelButton2(addView: contentView, collor: .clear, text: "Заметка:".loc(), collorText: .white)
        noteLabel.centerYAnchor.constraint(equalTo: labelNotes.centerYAnchor).isActive = true
        noteLabel.leadingAnchor.constraint(equalTo: view2.leadingAnchor, constant: 5).isActive = true
        noteLabel.trailingAnchor.constraint(equalTo: labelNotes.leadingAnchor, constant: -5).isActive = true
        
        // добавить скролл и функцию размещения картинок в ней
        
        contentView.addSubview(scrollPhoto)
        scrollPhoto.translatesAutoresizingMaskIntoConstraints = false
        scrollPhoto.backgroundColor = .clear
        scrollPhoto.isPagingEnabled = false // режим прокрутки
        scrollPhoto.showsVerticalScrollIndicator = false
        scrollPhoto.showsHorizontalScrollIndicator = true
        scrollPhoto.alwaysBounceHorizontal = true
        scrollPhoto.layer.cornerRadius = 10
        
        scrollPhoto.snp.makeConstraints { make in
            make.top.equalTo(labelNotes.snp_bottomMargin).offset(15)
            make.left.equalTo(view2.snp.left).offset(5)
            make.right.equalTo(view2.snp.right).offset(-5)
            make.height.equalTo(125)
        }
        
        
    }
    
    // MARK: БЕРУ ФОТО ИЗ МАССИВА И ДОБАВЛЯЮ ИХ В СКРОЛ-СЛАЙДЕР + НАСТРОЙКИ + КНОПКИ = работа уже без кор даты
    func settingScrollSlider() {
        scrollPhoto.subviews.forEach { $0.removeFromSuperview() }  // Удаляем все подвиды из scrollSliderView
        scrollPhoto.layer.sublayers?.removeAll()
        var xOffset: CGFloat = 0
        for (index, imageData) in arrayPhoto.enumerated() { //  это массив хранит Data
 
            // Извлекаю imageData из photoCell
            guard  let image = UIImage(data: imageData) else {
                print("Не удалось извлечь изображение из photoCell с индексом \(index)")
                continue // Пропускю текущую итерацию, если не удается получить изображение
            }
            let imageView = UIImageView(image: image)
            imageView.translatesAutoresizingMaskIntoConstraints = false
            imageView.contentMode = .scaleAspectFill
            imageView.clipsToBounds = true
            imageView.layer.cornerRadius = 10
            imageView.tag = index // Присваиваю тег для идентификации
            
            // Жест нажатия на фото
            imageView.isUserInteractionEnabled = true
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(imageTapped(_:)))
            imageView.addGestureRecognizer(tapGesture)
            

            scrollPhoto.addSubview(imageView)
            let with = contentView.frame.width / 3.4
            NSLayoutConstraint.activate([
                
                imageView.topAnchor.constraint(equalTo: scrollPhoto.topAnchor),
                imageView.bottomAnchor.constraint(equalTo: scrollPhoto.bottomAnchor),
                imageView.widthAnchor.constraint(equalToConstant: with),
                imageView.heightAnchor.constraint(equalToConstant: 120),
                imageView.leadingAnchor.constraint(equalTo: scrollPhoto.leadingAnchor, constant: xOffset),
                
            ])
            let with2 = contentView.frame.width / 3.4 + 15
            xOffset += with2 // 205 В конце цикла увеличиваем отступ для каждого фото
        }
        
        DispatchQueue.main.async {
            self.scrollPhoto.contentSize = CGSize(width: xOffset, height: self.scrollPhoto.frame.height)
            
        }
          
        
//        print("проверка вызова \(scrollPhoto.contentSize)") // я проверил - обновление контекнт сайз происходит и добавляется новое значение контентсайз = но при этом не происходит скрол изображений
//        
//        print("ширина of scrolSliderView: \(scrollPhoto.frame.width), высота: \(scrollPhoto.frame.height)")
    }


    // MARK: нажатие на фото - увеличить
    @objc private func imageTapped(_ sender: UITapGestureRecognizer) {
        guard let imageView = sender.view as? UIImageView, let image = imageView.image else { return }
        
        //  представление для увеличенного изображения
        let fullScreenView = UIView()
        fullScreenView.backgroundColor = UIColor.black.withAlphaComponent(0.7)
        fullScreenView.isUserInteractionEnabled = true
        
        let fullScreenImageView = UIImageView(image: image)
        fullScreenImageView.contentMode = .scaleAspectFit
        fullScreenImageView.isUserInteractionEnabled = true
        fullScreenImageView.translatesAutoresizingMaskIntoConstraints = false // Важно!
        
        //  жест увеличения
        let pinchGesture = UIPinchGestureRecognizer(target: self, action: #selector(handlePinchGesture(_:)))
        fullScreenImageView.addGestureRecognizer(pinchGesture)
        
        // для перемещения + ограничения
        let panGesture = UIPanGestureRecognizer(target: self, action: #selector(handlePanGesture(_:)))
        fullScreenImageView.addGestureRecognizer(panGesture)

        //  жест для закрытия
        let tapToDismiss = UITapGestureRecognizer(target: self, action: #selector(dismissFullScreenImage(_:)))
        tapToDismiss.numberOfTapsRequired = 1 //  количество тапов
        fullScreenView.addGestureRecognizer(tapToDismiss)
        
        
        fullScreenView.addSubview(fullScreenImageView)
        NSLayoutConstraint.activate([
            fullScreenImageView.topAnchor.constraint(equalTo: fullScreenView.topAnchor),
            fullScreenImageView.bottomAnchor.constraint(equalTo: fullScreenView.bottomAnchor),
            fullScreenImageView.leadingAnchor.constraint(equalTo: fullScreenView.leadingAnchor),
            fullScreenImageView.trailingAnchor.constraint(equalTo: fullScreenView.trailingAnchor)
        ])
        
        //  доступ к окну корректно для iOS 15+
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let rootViewController = windowScene.windows.first?.rootViewController {
            fullScreenView.frame = rootViewController.view.bounds
            rootViewController.view.addSubview(fullScreenView)
        }
    }
    
    
    
    // MARK:  для перемещения + ограничения
    @objc private func handlePinchGesture(_ gesture: UIPinchGestureRecognizer) {
        guard let imageView = gesture.view as? UIImageView else { return }
        imageView.transform = imageView.transform.scaledBy(x: gesture.scale, y: gesture.scale)
        gesture.scale = 1
    }
    
    // MARK:  жест для закрытия
    @objc private func dismissFullScreenImage(_ sender: UITapGestureRecognizer) {
        sender.view?.removeFromSuperview()
    }
    
    // MARK:  для перемещения + ограничения
    @objc private func handlePanGesture(_ gesture: UIPanGestureRecognizer) {
        guard let imageView = gesture.view as? UIImageView else { return }
        
        let translation = gesture.translation(in: imageView.superview)
        let newX = imageView.center.x + translation.x
        let newY = imageView.center.y + translation.y
        
        // Ограничение перемещение, чтобы изображение не выходило за пределы экрана
        let maxX = imageView.superview!.bounds.maxX - imageView.frame.width / 100
        let maxY = imageView.superview!.bounds.maxY - imageView.frame.height / 100
        let minX = imageView.superview!.bounds.minX + imageView.frame.width / 100
        let minY = imageView.superview!.bounds.minY + imageView.frame.height / 100
        
        
        imageView.center = CGPoint(x: min(max(newX, minX), maxX), y: min(max(newY, minY), maxY))
        
        gesture.setTranslation(.zero, in: imageView.superview)
    }
    
    
    @objc private func imageV1Tap(_ sender: UITapGestureRecognizer) {
        guard let imageView = sender.view as? UIImageView, let image = imageView.image else { return }
        
        //  представление для увеличенного изображения
        let fullScreenView = UIView()
        fullScreenView.backgroundColor = UIColor.black.withAlphaComponent(0.7)
        fullScreenView.isUserInteractionEnabled = true
        
        let fullScreenImageView = UIImageView(image: image)
        fullScreenImageView.contentMode = .scaleAspectFit
        fullScreenImageView.isUserInteractionEnabled = true
        fullScreenImageView.translatesAutoresizingMaskIntoConstraints = false // Важно!
        
        //  жест увеличения
        let pinchGesture = UIPinchGestureRecognizer(target: self, action: #selector(handlePinchGesture(_:)))
        fullScreenImageView.addGestureRecognizer(pinchGesture)
        
        // для перемещения + ограничения
        let panGesture = UIPanGestureRecognizer(target: self, action: #selector(handlePanGesture(_:)))
        fullScreenImageView.addGestureRecognizer(panGesture)
        
        //  жест для закрытия
        let tapToDismiss = UITapGestureRecognizer(target: self, action: #selector(dismissFullScreenImage(_:)))
        tapToDismiss.numberOfTapsRequired = 1 //  количество тапов
        fullScreenView.addGestureRecognizer(tapToDismiss)
        
        
        fullScreenView.addSubview(fullScreenImageView)
        NSLayoutConstraint.activate([
            fullScreenImageView.topAnchor.constraint(equalTo: fullScreenView.topAnchor),
            fullScreenImageView.bottomAnchor.constraint(equalTo: fullScreenView.bottomAnchor),
            fullScreenImageView.leadingAnchor.constraint(equalTo: fullScreenView.leadingAnchor),
            fullScreenImageView.trailingAnchor.constraint(equalTo: fullScreenView.trailingAnchor)
        ])
        
        //  доступ к окну корректно для iOS 15+
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let rootViewController = windowScene.windows.first?.rootViewController {
            fullScreenView.frame = rootViewController.view.bounds
            rootViewController.view.addSubview(fullScreenView)
        }
    }
    

    
}


