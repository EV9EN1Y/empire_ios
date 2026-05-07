//
//  NoteTableVC.swift
//  Empire
//
//  Created by Евгений Черников on 07.02.2025.
//

import Foundation
import UIKit

class NoteTableVC: BaseViewController, UITableViewDataSource, UITableViewDelegate {
    
    private let factoryLabels = FactoryLabels()
    private let factoryButton = FactoryButton()
    
    private let tableView = UITableView()
    
    private var constrBottom = NSLayoutConstraint()
    private var hasNotified2 = false
    var dataNotes = [String]()
    private var btnBack = UIButton()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        mainFunc()
    }
    
    private func mainFunc() {
        allOnject()
        hideKeyBoard()
        swipeRight()
        loadNotes()
        upTextForKeyboard()
    }
    
    // Метод для выгрузки данных из UserDefaults
    func loadNotes() {
        if let savedNotes = UserDefaults.standard.array(forKey: "notes") as? [String] {
            dataNotes = savedNotes 
        }
    }
    
    private func allOnject() {
        
        //кнопка назад
        btnBack =  factoryButton.buttonBack(addView: view, text: "назад".loc())
        btnBack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 5).isActive = true
        btnBack.topAnchor.constraint(equalTo: view.topAnchor, constant: 60).isActive = true
        btnBack.addTarget(self, action: #selector(backVCTop), for: .touchUpInside)
        
        // MARK: топ лейбл
        let topLab = factoryLabels.labelTop2(addView: view)
        topLab.text = "З А М Е Т К И".loc()
        topLab.leadingAnchor.constraint(equalTo: btnBack.trailingAnchor, constant: 10).isActive = true
        topLab.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -60).isActive = true
        
        //table
        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self
        tableView.delegate = self
        tableView.topAnchor.constraint(equalTo: view.topAnchor, constant: 100).isActive = true
        constrBottom = tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -60)
        constrBottom.isActive = true
        tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10).isActive = true
        tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10).isActive = true
        tableView.register(NoteCell.self, forCellReuseIdentifier: "NoteCell")
        
        tableView.backgroundColor = .white
        view.backgroundColor = .white
        
       
        
        
        //кнопка
        let button = factoryButton.button2(addSub: view, text: "Добавить заметку".loc())
        button.addTarget(self, action: #selector(tapBut), for: .touchUpInside)
        button.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -20).isActive = true
        
 
    }

    //действие кнопка назад
    @objc func backVCTop() {
        // Запуск вибрации
        let generator = UIImpactFeedbackGenerator(style: .rigid)
        generator.impactOccurred()
        self.navigationController?.popViewController(animated: true)
    }
    
    
    
    // MARK: -  жест нажатие для скрытия клавиатуры
    func hideKeyBoard() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }
    
    @objc func hideKeyboard() {
        UIView.animate(withDuration: 0.6) {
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
            self.navigationController?.popViewController(animated: true)
        }
    }
    
    // Обновление текста заметки (сохранение)
    func updateNoteAtIndex(_ index: Int, with text: String) {
        dataNotes[index] = text
        UserDefaults.standard.set(dataNotes, forKey: "notes")
    }
}

extension NoteTableVC {
    // Data
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dataNotes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
       
        guard let myCell = tableView.dequeueReusableCell(withIdentifier: "NoteCell", for: indexPath) as? NoteCell else {
            return UITableViewCell()
        }
        
        myCell.myTextView.text = dataNotes[indexPath.row]
        
        // Обработка изменения текста
        myCell.onTextChange = { [weak self] text in
            self?.updateNoteAtIndex(indexPath.row, with: text)
        }
        
        return myCell
    }
    
    // Добавить заметку
    @objc func tapBut() {
        let generator = UIImpactFeedbackGenerator(style: .rigid)
        generator.impactOccurred()
        
        dataNotes.append("")
        tableView.reloadData()

        UserDefaults.standard.set(dataNotes, forKey: "notes")
    }
    
    // Метод удаления заметки
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            let generator = UIImpactFeedbackGenerator(style: .rigid)
            generator.impactOccurred()
            
            dataNotes.remove(at: indexPath.row)
            tableView.reloadData()
            
            UserDefaults.standard.set(dataNotes, forKey: "notes")
        }
    }
    
    func tableView(_ tableView: UITableView, titleForDeleteConfirmationButtonForRowAt indexPath: IndexPath) -> String? {
        return "Удалить".loc()
    }
    
    
    func upTextForKeyboard(){
        //MARK: увед появление клавиатуры
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardShow4(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        //MARK: увед уборка клавиатуры
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardHide4(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    //MARK: при открытие клавиатуры
    @objc func keyboardShow4(_ notification: Notification) {
        UIView.animate(withDuration: 0.4) {
    
            self.constrBottom.isActive = false
            self.constrBottom = self.tableView.bottomAnchor.constraint(equalTo: self.view.bottomAnchor, constant: -370)
            self.constrBottom.isActive = true
            
            let contentOffset = CGPoint(x: 0, y: -400)
            self.tableView.setContentOffset(contentOffset, animated: true)

        }
    }
    
    //MARK: при скрытиe клавиатуры
    @objc func keyboardHide4(_ notification: Notification) {
        UIView.animate(withDuration: 0.4) {
    
            self.constrBottom.isActive = false
            self.constrBottom = self.tableView.bottomAnchor.constraint(equalTo: self.view.bottomAnchor, constant: -60)
            self.constrBottom.isActive = true
            
         
        
        }
    }
    
    // MARK: при скроле вниз - убрать клавиатуру
        func scrollViewDidScroll(_ scrollView: UIScrollView) {
            let offsetY = scrollView.contentOffset.y
            if offsetY <= -40 && !hasNotified2 {
                hasNotified2 = true
                print("убрать клавиатуру + сохранить заметку")
                UIView.animate(withDuration: 0.6) {
                    self.view.endEditing(true)
                }
            } else if offsetY > -40 {
                hasNotified2 = false
            }
            
            
        }
 
   
    
  
    
}
