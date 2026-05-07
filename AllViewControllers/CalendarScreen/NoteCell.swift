//
//  NoteCell.swift
//  Empire
//
//  Created by Евгений Черников on 07.02.2025.
//

import Foundation
import UIKit

class NoteCell: UITableViewCell, UITextViewDelegate {
    
    private let factoryUiview = FactoryUiview()
    private let factoryButton = FactoryButton()
    var myTextView = UITextView()
    
    var onTextChange: ((String) -> Void)?
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.backgroundColor = .white
        allFunc()
        hideKeyBoard()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func allFunc() {
        
        //MARK: зеленое вью
        let mainView = factoryUiview.createBackView3(addView: contentView)
        mainView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10).isActive = true
        mainView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor).isActive = true
        mainView.backgroundColor = .darkGrenCollor
       
        //text
        myTextView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(myTextView)
        myTextView.topAnchor.constraint(equalTo: mainView.topAnchor, constant: 10).isActive = true
        myTextView.bottomAnchor.constraint(equalTo: mainView.bottomAnchor, constant: -10).isActive = true
        myTextView.leadingAnchor.constraint(equalTo: mainView.leadingAnchor, constant: 10).isActive = true
        myTextView.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -60).isActive = true
        myTextView.backgroundColor = .white
        myTextView.layer.cornerRadius = 5
        myTextView.textContainer.maximumNumberOfLines = 0
        myTextView.font = .systemFont(ofSize: 16, weight: .regular)
        myTextView.isScrollEnabled = false
        myTextView.clipsToBounds = true
        myTextView.delegate = self
        myTextView.textContainerInset = UIEdgeInsets(top: 5, left: 5, bottom: 5, right: 5)
        myTextView.textColor = .black

        //MARK: кнопка заметок
        let butNot = UIButton()
        butNot.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(butNot)
        let image = UIImage(systemName: "document.on.document.fill")?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 25, weight: .regular))
        butNot.setImage(image, for: .normal)
        butNot.tintColor = .white
        butNot.topAnchor.constraint(equalTo: mainView.topAnchor, constant: 0).isActive = true
        butNot.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -5).isActive = true
        butNot.widthAnchor.constraint(equalToConstant: 50).isActive = true
        butNot.heightAnchor.constraint(equalToConstant: 50).isActive = true
        butNot.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapCopi)))
        
   
        
        
    }

   
    
    
    @objc func tapCopi() {
        // Запуск вибрации
        let generator = UIImpactFeedbackGenerator(style: .rigid)
        generator.impactOccurred()
        
        UIPasteboard.general.string = myTextView.text // в буфер обмена добавил

        // Создание UIAlertController
        let alert = UIAlertController(title: "Текст".loc(), message: "скопировано".loc(), preferredStyle: .alert) // создал алерт
        
        if let viewController = self.window?.rootViewController {
            viewController.present(alert, animated: true, completion: { // показать алерт
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                    alert.dismiss(animated: true, completion: nil)   // убрать алерт
                }
            })
        }
    }
 
    func textViewDidChange(_ textView: UITextView) {
        
        let size = textView.sizeThatFits(CGSize(width: textView.frame.width, height: .infinity))
        let tableView = superview as? UITableView
        if (tableView?.indexPath(for: self)) != nil {
            tableView?.beginUpdates()
            tableView?.endUpdates()
        }
        if let mainView = textView.superview {
            mainView.frame.size.height = size.height + 20
        }
        onTextChange?(textView.text) // передал в клоужер текст
    }
    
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
