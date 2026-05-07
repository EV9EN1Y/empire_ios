//
//  StartViewController.swift
//  Empire
//
//  Created by Евгений Черников on 12.01.2025.
//

import UIKit

class StartViewController: BaseViewController {

    var labelLoad = UILabel()
    let loadView = UIView()
    let image = UIImageView()
    let factoryLabels = FactoryLabels()
    
    private let textField = UITextField()

    
    override func viewDidLoad() { // до загрузки экрана
        super.viewDidLoad()
        view.backgroundColor = .black
        
        setupAllObject()
        loader()
    }

    override func viewDidAppear(_ animated: Bool) { // после показа экрана
        super.viewDidAppear(animated)
        animatedLoad()
        animatLineLoad()
        
        // костыль бл1дский от -- для клавы прогрев
        view.addSubview(textField)
        textField.becomeFirstResponder()
        textField.resignFirstResponder()
        
        let imagePicker = UIImagePickerController()
                imagePicker.sourceType = .photoLibrary
                present(imagePicker, animated: true, completion: nil)
               imagePicker.dismiss(animated: true, completion: nil)
        // до
    }
    

    private func setupAllObject(){
       
        let nameImage = UIImage(named: "экран загрузки1".loc())
        image.image = nameImage
        image.contentMode = .scaleAspectFill
        
        image.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(image)
        image.leadingAnchor.constraint(equalTo: view.leadingAnchor).isActive = true
        image.topAnchor.constraint(equalTo: view.topAnchor).isActive = true
        image.trailingAnchor.constraint(equalTo: view.trailingAnchor).isActive = true
        image.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: 5).isActive = true
        
        image.isUserInteractionEnabled = false
        image.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapImage)))
    }
    
    @objc func tapImage() {
            let nextVC = CalendarViewController()
            self.navigationController?.pushViewController(nextVC, animated: true)
    }
    
    private func loader() {
        
        labelLoad = factoryLabels.labelLoader(addView: view)
        labelLoad.text = "Загрузка".loc()
        labelLoad.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -60).isActive = true
        
        // полоска загрузки
        
        loadView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(loadView)
        loadView.backgroundColor = .white.withAlphaComponent(0.9)
        loadView.layer.cornerRadius = 7
        loadView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20).isActive = true
        loadView.topAnchor.constraint(equalTo: view.bottomAnchor, constant: -40).isActive = true
        loadView.heightAnchor.constraint(equalToConstant: 15).isActive = true
        
        
        
   }
    
    //анимация точки загрузка...
    private func animatedLoad() {
        animateLoadingDots(currentCount: 0)
    }

    // Анимация точки загрузки...
    private func animateLoadingDots(currentCount: Int) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {  self.labelLoad.text = "Загрузка.".loc()}
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {  self.labelLoad.text = "Загрузка..".loc() }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {  self.labelLoad.text = "Загрузка...".loc()}
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {  self.labelLoad.text = "Загрузка".loc()}
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {  self.labelLoad.text = "Загрузка.".loc()}
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {  self.labelLoad.text = "Загрузка..".loc()}
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.5) {  self.labelLoad.text = "Успешно!".loc()}
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.5) {  self.image.isUserInteractionEnabled = true }
        
    }
    
    // анимация линии загрузки
private func animatLineLoad() {
        let sizeLineMax = self.view.frame.width - 40
        self.loadView.widthAnchor.constraint(equalToConstant: sizeLineMax).isActive = true
        UIView.animate(withDuration: 3) { self.view.layoutIfNeeded() }
    }
}



extension StartViewController {
   
}
