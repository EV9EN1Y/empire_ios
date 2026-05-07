//
//  NewObjectVC.swift
//  Empire
//
//  Created by Евгений Черников on 17.01.2025.
//

import UIKit
import Photos
import CoreData


class NewObjectVC: BaseViewController, UIScrollViewDelegate, UIImagePickerControllerDelegate & UINavigationControllerDelegate {
    
    
    let manager = ManagerCoreData.shared // доступ к функциям по базе данных из кор
    var objectData: DataObjects? // получил доступ к данным из базы данных
    var persistentContainer: NSPersistentContainer?
    
    
    private let factoryLabels = FactoryLabels()
    private let factoryUiview = FactoryUiview()
    private let factoryButton = FactoryButton()
    private let factoryTextView = FactoryTextView()
    
    private let factoryAnmatet = FactoryAnmatet()
    
    
    private var mainView = UIView()
    
    private let contentView = UIView()
    private let scrollAll = UIScrollView()
    
    private let labFloor = UILabel()
    private let labNumberFlat = UILabel()
    private let labTypeObject = UILabel()
    private let labNotes = UILabel()
    private let labPhoto = UILabel()
    
    private let scrollPhoto = UIScrollView()
    private let buttonPhoto = UIButton()
    
    private  var btnBack = UIButton()
    
    var numberObject = UITextView()
    var textAdress = UITextView()
    var textFloor = UITextView()
    var textNumberFlat = UITextView()
    var typeObject = UITextView()
    var textNotes = UITextView()
    
    var arrayPhoto = [Data]()
    
    
    override func viewWillAppear(_ animated: Bool) {  // обновление данных перед появлением экрана
        manager.fetchAllObject()
    }
    
    
    //MARK:  V I E W   D I D   L O A D
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        arrayPhoto = objectData?.photoObject ?? []
        
        allObject()
        view.backgroundColor = .white
        swipeRight()
        hideKeyBoard()
        
        self.addImageInArray() //иначе ТОЖЕ не обновляется сайз скролла
        self.settingScrollSlider()
        
        DispatchQueue.main.async { //иначе не обновляется сайз скролла ТУТ ТОЖЕ НУЖНО
            self.addImageInArray()
            self.settingScrollSlider()
        }
       
        
    }
    
  //MARK: CORE DATA save
    func saveAllDataObjects() {
        if self.objectData == nil { // если данных нет то сохранить по первой
            self.manager.addNewObject(newNumberObject: self.numberObject.text ?? "a1",
                                      newAdressObject: self.textAdress.text ?? "a2",
                                      newFloorObject: self.textFloor.text ?? "a3",
                                      newFlatNumbObject: self.textNumberFlat.text ?? "a4",
                                      newNoteObject: self.textNotes.text ?? "a5",
                                      newPhotoObject: self.arrayPhoto )
        } else { // но если данные есть то перезаписать
            self.objectData?.updateAllObject(upnumberObject: self.numberObject.text ?? "b1",
                                             upadressObject: self.textAdress.text ?? "b2",
                                             upfloorObject: self.textFloor.text ?? "b3",
                                             upflatNumbObject: self.textNumberFlat.text ?? "b4",
                                             upnoteObject: self.textNotes.text ?? "b5",
                                             upphotoObject: self.arrayPhoto)
        }
    }
    
                                                                                                                        
    
    private func allObject() {
        
        //кнопка назад
        btnBack =  factoryButton.buttonBack(addView: view, text: "назад".loc())
        btnBack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 5).isActive = true
        btnBack.topAnchor.constraint(equalTo: view.topAnchor, constant: 60).isActive = true
        btnBack.addTarget(self, action: #selector(backVCTop), for: .touchUpInside)
        
        //MARK:  лейбл
        let topLab = factoryLabels.labelTop2(addView: view)
        topLab.text = "Н О В Ы Й  О Б Ъ Е К Т".loc()
        topLab.leadingAnchor.constraint(equalTo: btnBack.trailingAnchor, constant: 10).isActive = true
        topLab.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10).isActive = true
        
      
        
        
        //MARK:  кнопка
        let button = factoryButton.button2(addSub: view, text: "Сохранить".loc())
        button.addTarget(self, action: #selector(tapBut), for: .touchUpInside)
        button.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -50).isActive = true
        
        //MARK: главный скролл вью
        view.addSubview(scrollAll)
        scrollAll.translatesAutoresizingMaskIntoConstraints = false
        scrollAll.topAnchor.constraint(equalTo: view.topAnchor, constant: 110).isActive = true
        scrollAll.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -90).isActive = true
        scrollAll.leadingAnchor.constraint(equalTo: view.leadingAnchor).isActive = true
        scrollAll.trailingAnchor.constraint(equalTo: view.trailingAnchor).isActive = true
        scrollAll.alwaysBounceVertical = true
        scrollAll.delegate = self
        
        //MARK: контент вью
        scrollAll.addSubview(contentView)
        contentView.translatesAutoresizingMaskIntoConstraints = false
        contentView.backgroundColor = .clear
        contentView.topAnchor.constraint(equalTo: scrollAll.topAnchor).isActive = true
        contentView.bottomAnchor.constraint(equalTo: scrollAll.bottomAnchor, constant: 0).isActive = true
        contentView.leadingAnchor.constraint(equalTo: scrollAll.leadingAnchor).isActive = true
        contentView.trailingAnchor.constraint(equalTo: scrollAll.trailingAnchor).isActive = true
        contentView.widthAnchor.constraint(equalTo: scrollAll.widthAnchor).isActive = true
        contentView.heightAnchor.constraint(equalToConstant: 710).isActive = true
        
        //MARK:  главное вью
        mainView = factoryUiview.createBackView3(addView: contentView)
        mainView.topAnchor.constraint(equalTo: contentView.topAnchor).isActive = true
        mainView.heightAnchor.constraint(equalToConstant: 650 /*view.frame.height - 100*/).isActive = true
        
        
//        //MARK:  главное вью
//        mainView = factoryUiview.createBackView2(addView: view, add2: view)
//        mainView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -90).isActive = true
//        
        //MARK:  лейблы
        let labNumberObject = factoryLabels.labelParametrs(addView: mainView, text1: "Название:".loc())
        labNumberObject.topAnchor.constraint(equalTo: mainView.topAnchor, constant: 20).isActive = true
        
        let labAdress = factoryLabels.labelParametrs(addView: mainView, text1: "Адрес:".loc())
        labAdress.topAnchor.constraint(equalTo: labNumberObject.bottomAnchor, constant: 20).isActive = true
        
        let labFloor = factoryLabels.labelParametrs(addView: mainView, text1: "Этаж:".loc())
        labFloor.topAnchor.constraint(equalTo: labAdress.bottomAnchor, constant: 20).isActive = true
        
        let labNumberFlat = factoryLabels.labelParametrs(addView: mainView, text1: "№ кв:".loc())
        labNumberFlat.topAnchor.constraint(equalTo: labFloor.bottomAnchor, constant: 15).isActive = true
        
//        let labTypeObject = factoryLabels.labelParametrs(addView: mainView, text1: "Тип жилья:")
//        labTypeObject.topAnchor.constraint(equalTo: labNumberFlat.bottomAnchor, constant: 15).isActive = true
//        
        let labNotes = factoryLabels.labelParametrs(addView: mainView, text1: "Заметка:".loc())
        labNotes.topAnchor.constraint(equalTo: labNumberFlat.bottomAnchor, constant: 42.5).isActive = true
        
        let labPhoto = factoryLabels.labelParametrs(addView: mainView, text1: "Фото:".loc())
        labPhoto.topAnchor.constraint(equalTo: labNotes.bottomAnchor, constant: 50).isActive = true
        
        //MARK:  текстовые поля
        numberObject =  factoryTextView.make(addView: mainView, text: objectData?.numberObject ?? "", height: 35, labelY: labNumberObject, label2: labNotes, lines: 1)

        textAdress =  factoryTextView.make(addView: mainView, text: objectData?.adressObject ?? "", height: 45, labelY: labAdress, label2: labNotes, lines: 3)
        
        textFloor =  factoryTextView.make(addView: mainView, text: objectData?.floorObject ?? "", height: 35, labelY: labFloor, label2: labNotes, lines: 1)
        textFloor.keyboardType = .numberPad
        
        textNumberFlat =  factoryTextView.make(addView: mainView, text: objectData?.flatNumbObject ?? "", height: 35, labelY: labNumberFlat, label2: labNotes, lines: 1)
        textNumberFlat.keyboardType = .numberPad
//   ///     //////
//        typeObject =  factoryTextView.make(addView: mainView, text: "будет стерто поле это", height: 35, labelY: labTypeObject, label2: labTypeObject, lines: 1)
//       /////
        textNotes =  factoryTextView.make(addView: mainView, text: objectData?.noteObject ?? "", height: 85, labelY: labNotes, label2: labNotes, lines: 0)
        
        //MARK:  кнопка ДОБАВИТЬ ФОТО
        let buttonPhoto = factoryButton.button3(addSub: view, text: "Добавить фото".loc())
        buttonPhoto.centerYAnchor.constraint(equalTo: labPhoto.centerYAnchor).isActive = true
        buttonPhoto.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -20).isActive = true
        buttonPhoto.leadingAnchor.constraint(equalTo: textNotes.leadingAnchor, constant: 0).isActive = true
        buttonPhoto.addTarget(self, action: #selector(tapAddPhoto), for: .touchUpInside)
        
        
        
        //MARK:  СКРОЛЛ ДЛЯ ФОТОК
        mainView.addSubview(scrollPhoto)
        scrollPhoto.translatesAutoresizingMaskIntoConstraints = false
        scrollPhoto.backgroundColor = .clear
        scrollPhoto.isPagingEnabled = true // Важно: isPagingEnabled ДОЛЖЕН быть false для горизонтальной прокрутки
        scrollPhoto.showsVerticalScrollIndicator = false
        scrollPhoto.showsHorizontalScrollIndicator = true
        scrollPhoto.alwaysBounceHorizontal = true
        scrollPhoto.layer.cornerRadius = 10
       
//        scrollPhoto.backgroundColor = .red
        
        NSLayoutConstraint.activate([
            scrollPhoto.topAnchor.constraint(equalTo: buttonPhoto.bottomAnchor, constant: 20),
            scrollPhoto.leadingAnchor.constraint(equalTo: mainView.leadingAnchor, constant: 2),
            scrollPhoto.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -2),
            scrollPhoto.heightAnchor.constraint(equalToConstant: 330)
            
        ])
    }
    
    //действие кнопка назад
    @objc func backVCTop() {
        // Запуск вибрации
        let generator = UIImpactFeedbackGenerator(style: .rigid)
        generator.impactOccurred()
       // self.navigationController?.popViewController(animated: true)
        
        if let navigationController = self.navigationController {
            // Получаем текущий стек контроллеров
            var viewControllers = navigationController.viewControllers
            
            // Удаляем предыдущий контроллер (в данном случае, последний в стеке)
            viewControllers.remove(at: viewControllers.count - 2) // Удаляем предпоследний контроллер
            
            // Устанавливаем новый стек контроллеров
            navigationController.setViewControllers(viewControllers, animated: true)
            
            // Пушим текущий контроллер
            navigationController.pushViewController(AllObjectViewController(), animated: true)
        }
    }
    
    //MARK: КНОПКА СОХРАНИТЬ
    @objc func tapBut() {
        // действие - сохранить ячейку в коре дата
        saveAllDataObjects()
        
        if let navigationController = self.navigationController {
            // Получаем текущий стек контроллеров
            var viewControllers = navigationController.viewControllers
            
            // Удаляем предыдущий контроллер (в данном случае, последний в стеке)
            viewControllers.remove(at: viewControllers.count - 2) // Удаляем предпоследний контроллер
            
            // Устанавливаем новый стек контроллеров
            navigationController.setViewControllers(viewControllers, animated: true)
            
            // Пушим текущий контроллер
            navigationController.pushViewController(AllObjectViewController(), animated: true)
        }
    }
    
    
    //MARK: НАЖАЛ ДОБАВИТЬ ФОТО
    @objc func tapAddPhoto() {
        PHPhotoLibrary.requestAuthorization { status in
            DispatchQueue.main.async {
                switch status {
                case .authorized:
                    // Доступ разрешен
                    print("Доступ разрешен.")
                    self.presentImagePicker()
                    
                case .denied:
                    // Доступ отклонен
                    print("Доступ отклонен.")
                    self.showAccessDeniedAlert()
                    
                case .restricted:
                    // Доступ ограничен
                    print("Доступ к галерее ограничен.")
                    
                case .notDetermined:
                    // Статус доступа еще не определен
                    print("Статус доступа к галерее не определен.")
                    self.showAccessDeniedAlert()
                    
                case .limited:
                    // Статус лимитированного доступа
                    print("Лимитированный доступ к галерее.")
                    
                @unknown default:
                    break
                }
            }
        }
    }
    
    //MARK: АЛЕРТ РАЗРЕШИТЬ ДОСТУП К ФОТО
    func showAccessDeniedAlert() {
        let alert = UIAlertController(title: "Доступ к фото запрещен".loc(),
                                      message: "Пожалуйста, разрешите доступ к фото в настройках приложения.".loc(),
                                      preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Настройки".loc(), style: .default, handler: { _ in
            if let url = URL(string: UIApplication.openSettingsURLString) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            }
        }))
        
        alert.addAction(UIAlertAction(title: "Отмена".loc(), style: .cancel, handler: nil))
        
        self.present(alert, animated: true, completion: nil)
    }
    
    //MARK: доступ к фото есть - открываю пиккер
    private func presentImagePicker() {
        let imagePicker = UIImagePickerController()
        imagePicker.sourceType = .photoLibrary
        imagePicker.delegate = self
        self.present(imagePicker, animated: true, completion: nil)
    }
    
    // MARK: - Обработка выбора изображения пикера
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
        picker.dismiss(animated: true, completion: {
            
            if let image = info[.originalImage] as? UIImage {
                
                DispatchQueue.main.async {
                    
                    print("Пикер успешно выбрал изображение")
                    
                    if let imageData = image.jpegData(compressionQuality: 1.0) {
                        // Конвертация изображения в Data
                        let newPhoto = imageData // Одно изображение

                        self.arrayPhoto.append(newPhoto)
                        
                     }
                    self.addImageInArray()
                    self.settingScrollSlider()
                }
            }
        })
    }
    
    //MARK: ИЗ КОР ДАТА ПОМЕЩАЮ ФОТО В МЕСТНЫЙ МАССИВ
    func addImageInArray(){
     
        
    }
    
    // MARK: БЕРУ ФОТО ИЗ МАССИВА И ДОБАВЛЯЮ ИХ В СКРОЛ-СЛАЙДЕР + НАСТРОЙКИ + КНОПКИ = работа уже без кор даты
    func settingScrollSlider() {
        //   arrayImageSlider = main?.photo ?? [] // получаю все фото из кордата типа DATA
        
        print("в массиве число элементов = \(arrayPhoto.count)")
        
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
            
            // Кнопка удаления
            let delButton = UIButton(type: .system)
            if let deleteImage = UIImage(systemName: "multiply")?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 47, weight: .regular)) {
                delButton.setImage(deleteImage, for: .normal)
                delButton.tintColor = .white
                delButton.backgroundColor = .clear
                delButton.alpha = 0.5
                delButton.layer.cornerRadius = 20
            }
            delButton.translatesAutoresizingMaskIntoConstraints = false
            delButton.addTarget(self, action: #selector(deleteImage(_:)), for: .touchUpInside)
            delButton.tag = index
            
            scrollPhoto.addSubview(imageView)
            scrollPhoto.addSubview(delButton)
            
            NSLayoutConstraint.activate([
                
                imageView.topAnchor.constraint(equalTo: scrollPhoto.topAnchor),
                imageView.bottomAnchor.constraint(equalTo: scrollPhoto.bottomAnchor),
                imageView.widthAnchor.constraint(equalToConstant: 195),
                imageView.heightAnchor.constraint(equalToConstant: 280),
                imageView.leadingAnchor.constraint(equalTo: scrollPhoto.leadingAnchor, constant: xOffset),
                
                delButton.topAnchor.constraint(equalTo: imageView.topAnchor, constant: 10),
                delButton.trailingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: -10),
                delButton.heightAnchor.constraint(equalToConstant: 30),
                delButton.widthAnchor.constraint(equalToConstant: 30)
            ])
            
            xOffset += 205 // В конце цикла увеличиваем отступ для каждого фото
        }
        
     
            self.scrollPhoto.contentSize = CGSize(width: xOffset, height: self.scrollPhoto.frame.height)
        
        print("проверка вызова \(scrollPhoto.contentSize)") // я проверил - обновление контекнт сайз происходит и добавляется новое значение контентсайз = но при этом не происходит скрол изображений
        
        print("ширина of scrolSliderView: \(scrollPhoto.frame.width), высота: \(scrollPhoto.frame.height)")
        
     
        
    }
    
    private func uodateScroll() {
        self.addImageInArray()
        self.settingScrollSlider()
    }
    
    
    // MARK: удалить фото
    @objc func deleteImage(_ sender: UIButton) {
        
        let index = sender.tag

        var currentPhotos = arrayPhoto
        
        guard index >= 0 && index < currentPhotos.count else {
            print("Ошибка: некорректный индекс для удаления.")
            return
        }
        
        currentPhotos.remove(at: index)
        arrayPhoto = currentPhotos
        
        self.addImageInArray()
        self.settingScrollSlider()
        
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
    
}


extension NewObjectVC {
    // MARK: -  жест нажатие для скрытия клавиатуры (при нажатии на любое место экрана)
    func hideKeyBoard() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }
    
    @objc func hideKeyboard() {
        UIView.animate(withDuration: 0.6 ) {
            self.view.endEditing(true)
           
        }
    }
    
    // MARK: -  свайп вправо от левого края
    func swipeRight() {
        let tapGesture2 = UISwipeGestureRecognizer(target: self, action: #selector(swipeLeftFunc))
        tapGesture2.direction = .right
        tapGesture2.cancelsTouchesInView = false
        self.view.addGestureRecognizer(tapGesture2)
    }
    @objc func swipeLeftFunc(_ gesture: UISwipeGestureRecognizer) {
        let location = gesture.location(in: view)
        if location.x < 150 {
            //сохраняю данные в базу при нажатии на сохранить и потом уже выход на предыдущий экран
            saveAllDataObjects()
         //   self.navigationController?.popViewController(animated:  true) // выход на предыдущ экран
            
            if let navigationController = self.navigationController {
                // Получаем текущий стек контроллеров
                var viewControllers = navigationController.viewControllers
                
                // Удаляем предыдущий контроллер (в данном случае, последний в стеке)
                viewControllers.remove(at: viewControllers.count - 2) // Удаляем предпоследний контроллер
                
                // Устанавливаем новый стек контроллеров
                navigationController.setViewControllers(viewControllers, animated: true)
                
                // Пушим текущий контроллер
                navigationController.pushViewController(AllObjectViewController(), animated: true)
            }
        }
    }
    
    
    
}
