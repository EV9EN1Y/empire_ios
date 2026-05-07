//
//  CalendarCellVC.swift
//  Empire
//
//  Created by Евгений Черников on 14.01.2025.
//
//
import Foundation
import UIKit

class CalendarCellVC: UITableViewCell, UINavigationControllerDelegate, UITextViewDelegate , UIScrollViewDelegate {
    
    private let factoryLabels = FactoryLabels()
    private let factoryUiview = FactoryUiview()
    private let calendarViewController = CalendarViewController()
    private let changeCollorTextOfTap = ChangeCollorTextOfTap()
    
    private let modelData = ModelData()
    
    private let mainViewCell = UIView()
    private let stack1Horiz = UIStackView()
    private let stack2Virt = UIStackView()
     var arrayCell = [Int]()
         
     var arrayValue = [String]()
    private var viewBack = UIView()
   
        
    var labelMouth = UILabel()
    var sizeSquerDays = CGFloat()
    var heightMain = CGFloat()
   
    var textView = UITextView()
    
    var onTextChange: ((String) -> Void)?
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.backgroundColor =  .white
        allOblect()
    //    upTextForKeyboard()
    }
    
    
    private func allOblect(){
        setupContentView()
        setupContent()
        settNote()
        hideKeyBoard()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func  setupContentView(){
        contentView.addSubview(mainViewCell)
        mainViewCell.translatesAutoresizingMaskIntoConstraints = false
        mainViewCell.backgroundColor = .clear
        mainViewCell.layer.cornerRadius = 15
        
        mainViewCell.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 0).isActive = true
        mainViewCell.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 5).isActive = true
        mainViewCell.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -5).isActive = true
        mainViewCell.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -220).isActive = true
        
        
        changeCollorTextOfTap.setShadow(view: mainViewCell)
    }
    
    private func  setupContent(){
        labelMouth = factoryLabels.labelButton(addView: mainViewCell)
        labelMouth.topAnchor.constraint(equalTo: mainViewCell.topAnchor, constant: 10).isActive = true
        labelMouth.bottomAnchor.constraint(equalTo: mainViewCell.bottomAnchor, constant: -500).isActive = true
        
        //фон светло - зеленый
        viewBack = self.factoryUiview.createBackView(addView: self.mainViewCell)
        viewBack.topAnchor.constraint(equalTo: self.mainViewCell.topAnchor, constant: 125).isActive = true
        viewBack.heightAnchor.constraint(equalToConstant: 610).isActive = true

        
        DispatchQueue.main.async {
            //стек
            self.stack1Horiz.translatesAutoresizingMaskIntoConstraints = false
            self.viewBack.addSubview(self.stack1Horiz)
            self.stack1Horiz.axis = .horizontal
            self.stack1Horiz.distribution = .fillEqually
            self.stack1Horiz.spacing = 2
            
            self.stack1Horiz.leadingAnchor.constraint(equalTo: self.mainViewCell.leadingAnchor, constant: 10).isActive = true
            self.stack1Horiz.trailingAnchor.constraint(equalTo: self.mainViewCell.trailingAnchor, constant: -10).isActive = true
            self.stack1Horiz.topAnchor.constraint(equalTo: self.labelMouth.bottomAnchor, constant: 20).isActive = true
            
            let days = ["ПН".loc(), "ВТ".loc(), "СР".loc(), "ЧТ".loc(), "ПТ".loc(), "СБ".loc(), "ВС".loc()]
            for day in days {
                let dayLabel = self.factoryLabels.createDaysWeek(addView: self.stack1Horiz, size: self.sizeSquerDays, text: day)
                self.stack1Horiz.addArrangedSubview(dayLabel)
            }
            self.createCalendar()
        }
    }
    
    func createCalendar() { // приходит массив его элементы -= кол дней в неделях (всего 7 элеметов)
        
     //   arrayCell =  [1, 7, 7, 7, 6] // такой массив должен содаться в тейбл вью и передаться в этот класс
       // arrayValue = ["", "1", "2", "3", "4", "5\nA K", "6", "7", "8", "9", "10\nA", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26\nK", "27", "28", "29", "30", "", "", "", "", "", "", ""] // такой массив тоже приходит из тейбл вью

        for _ in arrayCell {
            
            // вертикальный стек
            let stackVertMain = UIStackView()
            stackVertMain.translatesAutoresizingMaskIntoConstraints = false
            self.viewBack.addSubview(stackVertMain)
            stackVertMain.axis = .vertical
            stackVertMain.distribution = .fillEqually
            stackVertMain.spacing = 2
            stackVertMain.leadingAnchor.constraint(equalTo: self.mainViewCell.leadingAnchor, constant: 10).isActive = true
            stackVertMain.trailingAnchor.constraint(equalTo: self.mainViewCell.trailingAnchor, constant: -10).isActive = true
            stackVertMain.topAnchor.constraint(equalTo: self.stack1Horiz.bottomAnchor, constant: 15).isActive = true
            
            // 6 недель
            let ar1 = sortAr(numb1: 0, numb2: 6, arrAll: arrayValue)
            let ar2 = sortAr(numb1: 7, numb2: 13, arrAll: arrayValue)
            let ar3 = sortAr(numb1: 14, numb2: 20, arrAll: arrayValue)
            let ar4 = sortAr(numb1: 21, numb2: 27, arrAll: arrayValue)
            let ar5 = sortAr(numb1: 28, numb2: 34, arrAll: arrayValue)
            let ar6 = sortAr(numb1: 35, numb2: 41, arrAll: arrayValue)
            
            // это горизонтальные стеки в каждом по 7 дней недели
            let stack1 = createHorizStack(addSub: viewBack, lead: stackVertMain, right: stackVertMain, count: arrayCell[0], arraySt: ar1)
            let stack2 = createHorizStack(addSub: viewBack, lead: stackVertMain, right: stackVertMain, count: arrayCell[1], arraySt: ar2)
            let stack3 = createHorizStack(addSub: viewBack, lead: stackVertMain, right: stackVertMain, count: arrayCell[2], arraySt: ar3)
            let stack4 = createHorizStack(addSub: viewBack, lead: stackVertMain, right: stackVertMain, count: arrayCell[3], arraySt: ar4)
            let stack5 = createHorizStack(addSub: viewBack, lead: stackVertMain, right: stackVertMain, count: arrayCell[4], arraySt: ar5)
            let stack6 = createHorizStack(addSub: viewBack, lead: stackVertMain, right: stackVertMain, count: arrayCell[5], arraySt: ar6)

            // добавляю горизонтальные стеки в вертикальный
            stackVertMain.addArrangedSubview(stack1)
            stackVertMain.addArrangedSubview(stack2)
            stackVertMain.addArrangedSubview(stack3)
            stackVertMain.addArrangedSubview(stack4)
            stackVertMain.addArrangedSubview(stack5)
            stackVertMain.addArrangedSubview(stack6)
        }
    }
    
    // создает стек и добавляет в него дни недели
    func createHorizStack(addSub: UIView, lead: UIStackView, right: UIStackView, count: Int, arraySt: [String]) -> UIStackView {
        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        addSub.addSubview(stack)
        stack.axis = .horizontal
        stack.distribution = .fillEqually
        stack.spacing = 2
        stack.leadingAnchor.constraint(equalTo: lead.leadingAnchor).isActive =  true
        stack.trailingAnchor.constraint(equalTo: right.trailingAnchor).isActive = true
        
        let d1 =  factoryLabels.createDaysMounht(addView: stack, size: sizeSquerDays, text: "") // 1 день
        let d2 =  factoryLabels.createDaysMounht(addView: stack, size: sizeSquerDays, text: "")
        let d3 =  factoryLabels.createDaysMounht(addView: stack, size: sizeSquerDays, text: "")
        let d4 =  factoryLabels.createDaysMounht(addView: stack, size: sizeSquerDays, text: "")
        let d5 =  factoryLabels.createDaysMounht(addView: stack, size: sizeSquerDays, text: "")
        let d6 =  factoryLabels.createDaysMounht(addView: stack, size: sizeSquerDays, text: "")
        let d7 =  factoryLabels.createDaysMounht(addView: stack, size: sizeSquerDays, text: "")
        
        let arrayDayWeek = [d1, d2, d3, d4, d5, d6, d7] //дни недель  7 дней в строчке горизонтальной
        
        let ar1 = arraySt
        
     //   print("--=-=1--1-111--1=-=1-=2-12-=--==== \(ar1)")
        
        func daySet() { //дни недель  7 дней в строчке горизонтальной
            
            (d1.text = ar1[0]) ; if Int(ar1[0]) == nil  { d1.backgroundColor = .calendBackCollor; d1.layer.borderWidth = 0}
            if ar1[0] == "" { d1.backgroundColor = .clear; d1.layer.borderWidth = 0 }
            
            (d2.text = ar1[1]) ; if Int(ar1[1]) == nil  { d2.backgroundColor = .calendBackCollor; d2.layer.borderWidth = 0}
            if ar1[1] == "" { d2.backgroundColor = .clear; d2.layer.borderWidth = 0 }
            
            (d3.text = ar1[2]) ; if Int(ar1[2]) == nil  { d3.backgroundColor = .calendBackCollor; d3.layer.borderWidth = 0}
            if ar1[2] == "" { d3.backgroundColor = .clear; d3.layer.borderWidth = 0 }
            
            (d4.text = ar1[3]) ; if Int(ar1[3]) == nil  { d4.backgroundColor = .calendBackCollor; d4.layer.borderWidth = 0}
            if ar1[3] == "" { d4.backgroundColor = .clear; d4.layer.borderWidth = 0 }
            
            (d5.text = ar1[4]) ; if Int(ar1[4]) == nil  { d5.backgroundColor = .calendBackCollor; d5.layer.borderWidth = 0}
            if ar1[4] == "" { d5.backgroundColor = .clear; d5.layer.borderWidth = 0 }
            
            (d6.text = ar1[5]) ; if Int(ar1[5]) == nil  { d6.backgroundColor = .calendBackCollor; d6.layer.borderWidth = 0}
            if ar1[5] == "" { d6.backgroundColor = .clear; d6.layer.borderWidth = 0 }
            
            (d7.text = ar1[6]) ; if Int(ar1[6]) == nil  { d7.backgroundColor = .calendBackCollor; d7.layer.borderWidth = 0}
            if ar1[6] == "" { d7.backgroundColor = .clear; d7.layer.borderWidth = 0 }
                        
            if labelMouth.text == "ФЕВРАЛЬ".loc() {
                if ar1[6] == "28" {
                    
                }
            }
        }

//print("========================================\(count)")
        
        switch count {  // каунт - это число дней в неделе - в строке (визуально)
            
        case 7:
            daySet()
            for i in arrayDayWeek { stack.addArrangedSubview(i)  }

        case 1: // если в недели 1 день то первые 6 скрыты
            daySet()
            for i in arrayDayWeek {  stack.addArrangedSubview(i)  }
            
        case 2:
            daySet()
            for i in arrayDayWeek {
                stack.addArrangedSubview(i)
            }
            
        case 3:
            daySet()
            for i in arrayDayWeek {
                stack.addArrangedSubview(i)
            }
        case 4:
            
            daySet()
            for i in arrayDayWeek {
                stack.addArrangedSubview(i)
            }
        case 5:
            daySet()
            for i in arrayDayWeek {
                stack.addArrangedSubview(i)
            }
            
        case 6:
            daySet()
            for i in arrayDayWeek {
                stack.addArrangedSubview(i)
            }
            
        case 8:
            daySet()
            for i in arrayDayWeek {
                stack.addArrangedSubview(i)
            }
            
        case 9:
            daySet()
            for i in arrayDayWeek {
                stack.addArrangedSubview(i)
            }
            
        default:
            d1.isHidden = true
            d2.isHidden = true
            d3.isHidden = true
            d4.isHidden = true
            d5.isHidden = true
            d6.isHidden = true
            d7.isHidden = true
            print("проблема со свитч в calendarcellvc in func createHorizStack!")
            
            for i in arrayDayWeek {
                stack.addArrangedSubview(i)
            }
        }
        return stack
    }
    
    
    
    
    // беру iz из массива элементы нужного диапазона индекса и помещает в другой масс
    func sortAr(numb1: Int, numb2: Int, arrAll: [String]) -> [String] {
        var arrRez = [String]()
        
        guard numb1 >= 0, numb2 < arrAll.count, numb1 <= numb2 else {
            return arrRez
        }
        
        arrRez = Array(arrAll[numb1...numb2])
        
     //   print("kz-k-k-k-k-k-k-k-kk---==== \(arrRez)")
        return arrRez
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
//    //MARK:  все что относится к заметке
    func settNote() {
        
        //MARK: лейбл заметка
        var labelNotes = UILabel()
        labelNotes = factoryLabels.labelButton(addView: contentView)
        labelNotes.topAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -240).isActive = true
        labelNotes.text = "Заметка на текущий месяц".loc()
        labelNotes.backgroundColor = .clear
        labelNotes.textColor = .black
        
        //MARK: текст вью заметки
        textView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(textView)
        textView.textColor = .black
        textView.backgroundColor = .white
        textView.font = .systemFont(ofSize: 16, weight: .regular)
        textView.layer.cornerRadius = 10
        textView.clipsToBounds = true
        textView.delegate = self
        textView.textContainerInset = UIEdgeInsets(top: 5, left: 5, bottom: 5, right: 5)
        textView.setContentCompressionResistancePriority(.required, for: .vertical)
        textView.isScrollEnabled = false

        textView.topAnchor.constraint(equalTo: labelNotes.bottomAnchor, constant: 10).isActive = true
        textView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 15).isActive = true
        textView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -15).isActive = true
       
      
        
    }
    
    //MARK: контроль вводимых данных в текст поле
    func textViewDidChange(_ textView: UITextView) {
        
//
        
        let text = textView.text ?? ""
        
        let numberOfLines = text.components(separatedBy: .newlines).count
        
        if numberOfLines > 9 {
            let lines = text.components(separatedBy: .newlines)
            let limitedText = lines.prefix(9).joined(separator: "\n")
            textView.text = limitedText
            textView.selectedTextRange = textView.textRange(from: textView.endOfDocument, to: textView.endOfDocument)
        }
        
        let attributedString = NSMutableAttributedString(string: text)
        
        // Устанавливаем базовые атрибуты для всего текста
        let attributes: [NSAttributedString.Key: Any] = [
            .font: UIFont.systemFont(ofSize: 16),
            .foregroundColor: UIColor.black
        ]
        attributedString.addAttributes(attributes, range: NSRange(location: 0, length: attributedString.length))
        
        // Паттерн для поиска цифр
        let pattern = "[0-9]"
        let regex = try? NSRegularExpression(pattern: pattern)
        
        // Нахождение совпадений
        let matches = regex?.matches(in: text, range: NSRange(location: 0, length: text.count))
        
        for match in matches ?? [] {
            attributedString.addAttribute(.foregroundColor, value: UIColor.blue, range: match.range) // Цвет для цифр
            attributedString.addAttribute(.font, value: UIFont.boldSystemFont(ofSize: 16), range: match.range) // Шрифт для цифр
        }
        
    
        
        textView.attributedText = attributedString
        
    
                // Проверяем, если количество строк больше 10
        if numberOfLines > 10 {
            // Получаем текст до 10 (последней строки)
            let lines = text.components(separatedBy: .newlines)
            let limitedText = lines.prefix(10).joined(separator: "\n")
            textView.text = limitedText
            
            // Устанавливаем курсор в конец текста
            textView.selectedTextRange = textView.textRange(from: textView.endOfDocument, to: textView.endOfDocument)
            
        }
        onTextChange?(textView.text) // передал в клоужер текст
    }


    
}



extension CalendarCellVC {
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


//
//
//import Foundation
//import UIKit
//
//class CalendarCellVC: UITableViewCell, UINavigationControllerDelegate, UITextViewDelegate , UIScrollViewDelegate {
//    
//    private let factoryLabels = FactoryLabels()
//    private let factoryUiview = FactoryUiview()
//    private let calendarViewController = CalendarViewController()
//    
//    
//    private let mainViewCell = UIView()
//    private let stack1Horiz = UIStackView()
//    private let stack2Virt = UIStackView()
//    private var arrayCell = [Int]()
//    private var arrayValue = [String]()
//    private var viewBack = UIView()
//   
//        
//    var labelMouth = UILabel()
//    var sizeSquerDays = CGFloat()
//    var heightMain = CGFloat()
//   
//    var textView = UITextView()
//    
//    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
//        super.init(style: style, reuseIdentifier: reuseIdentifier)
//        contentView.backgroundColor =  .white
//        allOblect()
//    //    upTextForKeyboard()
//    }
//    
//    
//    private func allOblect(){
//        setupContentView()
//        setupContent()
//        settNote()
//        hideKeyBoard()
//    }
//    
//    required init?(coder: NSCoder) {
//        fatalError("init(coder:) has not been implemented")
//    }
//    
//    
//    private func  setupContentView(){
//        contentView.addSubview(mainViewCell)
//        mainViewCell.translatesAutoresizingMaskIntoConstraints = false
//        mainViewCell.backgroundColor = .clear
//        mainViewCell.layer.cornerRadius = 15
//        mainViewCell.backgroundColor = .calendBackCollor
//        
//        mainViewCell.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 0).isActive = true
//        mainViewCell.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 5).isActive = true
//        mainViewCell.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -5).isActive = true
//        mainViewCell.bottomAnchor.constraint(equalTo: contentView.bottomAnchor).isActive = true
//        
//    }
//    
//    private func  setupContent(){
//        labelMouth = factoryLabels.labelButton(addView: mainViewCell)
//        labelMouth.topAnchor.constraint(equalTo: mainViewCell.topAnchor, constant: 10).isActive = true
//        
//        
//        //фон светло - зеленый
//        viewBack = self.factoryUiview.createBackView(addView: self.mainViewCell)
//        viewBack.topAnchor.constraint(equalTo: self.mainViewCell.topAnchor, constant: 125).isActive = true
//     //   viewBack.heightAnchor.constraint(equalToConstant: 570).isActive = true
//        viewBack.bottomAnchor.constraint(equalTo: self.mainViewCell.bottomAnchor, constant: -10).isActive = true
//        
//        DispatchQueue.main.async {
//            //стек
//            self.stack1Horiz.translatesAutoresizingMaskIntoConstraints = false
//            self.viewBack.addSubview(self.stack1Horiz)
//            self.stack1Horiz.axis = .horizontal
//            self.stack1Horiz.distribution = .fillEqually
//            self.stack1Horiz.spacing = 2
//            
//            self.stack1Horiz.leadingAnchor.constraint(equalTo: self.mainViewCell.leadingAnchor, constant: 10).isActive = true
//            self.stack1Horiz.trailingAnchor.constraint(equalTo: self.mainViewCell.trailingAnchor, constant: -10).isActive = true
//            self.stack1Horiz.topAnchor.constraint(equalTo: self.labelMouth.bottomAnchor, constant: 20).isActive = true
//            
//            let days = ["ПН", "ВТ", "СР", "ЧТ", "ПТ", "СБ", "ВС"]
//            for day in days {
//                let dayLabel = self.factoryLabels.createDaysWeek(addView: self.stack1Horiz, size: self.sizeSquerDays, text: day)
//                self.stack1Horiz.addArrangedSubview(dayLabel)
//            }
//            self.createCalendar()
//        }
//    }
//    
//    func createCalendar() { // приходит массив его элементы -= кол дней в неделях (всего 7 элеметов)
//        
//        arrayCell = [6, 7, 7, 7, 6] // такой массив должен содаться в тейбл вью и передаться в этот класс
//        arrayValue = ["", "1", "2", "3", "4", "5\nA K", "6", "7", "8", "9", "10\nA", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26\nK", "27", "28", "29", "30", "", "", "", "", "", "", ""] // такой массив тоже приходит из тейбл вью
//
//        for _ in arrayCell {
//            
//            // вертикальный стек
//            let stackVertMain = UIStackView()
//            stackVertMain.translatesAutoresizingMaskIntoConstraints = false
//            self.viewBack.addSubview(stackVertMain)
//            stackVertMain.axis = .vertical
//            stackVertMain.distribution = .fillEqually
//            stackVertMain.spacing = 2
//            
//            stackVertMain.leadingAnchor.constraint(equalTo: self.mainViewCell.leadingAnchor, constant: 10).isActive = true
//            stackVertMain.trailingAnchor.constraint(equalTo: self.mainViewCell.trailingAnchor, constant: -10).isActive = true
//            stackVertMain.topAnchor.constraint(equalTo: self.stack1Horiz.bottomAnchor, constant: 15).isActive = true
//            
//            let ar1 = sortAr(numb1: 0, numb2: 6, arrAll: arrayValue)
//            let ar2 = sortAr(numb1: 7, numb2: 13, arrAll: arrayValue)
//            let ar3 = sortAr(numb1: 14, numb2: 20, arrAll: arrayValue)
//            let ar4 = sortAr(numb1: 21, numb2: 27, arrAll: arrayValue)
//            let ar5 = sortAr(numb1: 28, numb2: 34, arrAll: arrayValue)
//
//            // это горизонтальные стеки
//            let stack1 = createHorizStack(addSub: viewBack, lead: stackVertMain, right: stackVertMain, count: arrayCell[0], arraySt: ar1)
//            let stack2 = createHorizStack(addSub: viewBack, lead: stackVertMain, right: stackVertMain, count: arrayCell[1], arraySt: ar2)
//            let stack3 = createHorizStack(addSub: viewBack, lead: stackVertMain, right: stackVertMain, count: arrayCell[2], arraySt: ar3)
//            let stack4 = createHorizStack(addSub: viewBack, lead: stackVertMain, right: stackVertMain, count: arrayCell[3], arraySt: ar4)
//            let stack5 = createHorizStack(addSub: viewBack, lead: stackVertMain, right: stackVertMain, count: arrayCell[4], arraySt: ar5)
//
//            //     добавляю горизонтальные стеки в вертикальный
//            stackVertMain.addArrangedSubview(stack1)
//            stackVertMain.addArrangedSubview(stack2)
//            stackVertMain.addArrangedSubview(stack3)
//            stackVertMain.addArrangedSubview(stack4)
//            stackVertMain.addArrangedSubview(stack5)
//        }
//    }
//    
//    // создает стек и добавляет в него дни недели
//    func createHorizStack(addSub: UIView, lead: UIStackView, right: UIStackView, count: Int, arraySt: [String]) -> UIStackView {
//        let stack = UIStackView()
//        stack.translatesAutoresizingMaskIntoConstraints = false
//        addSub.addSubview(stack)
//        stack.axis = .horizontal
//        stack.distribution = .fillEqually
//        stack.spacing = 2
//        stack.leadingAnchor.constraint(equalTo: lead.leadingAnchor).isActive =  true
//        stack.trailingAnchor.constraint(equalTo: right.trailingAnchor).isActive = true
//        
//        let d1 =  factoryLabels.createDaysMounht(addView: stack, size: sizeSquerDays, text: "")
//        let d2 =  factoryLabels.createDaysMounht(addView: stack, size: sizeSquerDays, text: "")
//        let d3 =  factoryLabels.createDaysMounht(addView: stack, size: sizeSquerDays, text: "")
//        let d4 =  factoryLabels.createDaysMounht(addView: stack, size: sizeSquerDays, text: "")
//        let d5 =  factoryLabels.createDaysMounht(addView: stack, size: sizeSquerDays, text: "")
//        let d6 =  factoryLabels.createDaysMounht(addView: stack, size: sizeSquerDays, text: "")
//        let d7 =  factoryLabels.createDaysMounht(addView: stack, size: sizeSquerDays, text: "")
//        let arrayDayWeek = [d1, d2, d3, d4, d5, d6, d7]
//        
//        let ar1 = arraySt
//        
//        func daySet() {
//            
//            (d1.text = ar1[0]) ; if Int(ar1[0]) == nil  { d1.backgroundColor = .calendBackCollor; d1.layer.borderWidth = 0}
//            if ar1[0] == "" { d1.backgroundColor = .clear; d1.layer.borderWidth = 0 }
//            
//            (d2.text = ar1[1]) ; if Int(ar1[1]) == nil  { d2.backgroundColor = .calendBackCollor; d2.layer.borderWidth = 0}
//            if ar1[1] == "" { d2.backgroundColor = .clear; d2.layer.borderWidth = 0 }
//            
//            (d3.text = ar1[2]) ; if Int(ar1[2]) == nil  { d3.backgroundColor = .calendBackCollor; d3.layer.borderWidth = 0}
//            if ar1[2] == "" { d3.backgroundColor = .clear; d3.layer.borderWidth = 0 }
//            
//            (d4.text = ar1[3]) ; if Int(ar1[3]) == nil  { d4.backgroundColor = .calendBackCollor; d4.layer.borderWidth = 0}
//            if ar1[3] == "" { d4.backgroundColor = .clear; d4.layer.borderWidth = 0 }
//            
//            (d5.text = ar1[4]) ; if Int(ar1[4]) == nil  { d5.backgroundColor = .calendBackCollor; d5.layer.borderWidth = 0}
//            if ar1[4] == "" { d5.backgroundColor = .clear; d5.layer.borderWidth = 0 }
//            
//            (d6.text = ar1[5]) ; if Int(ar1[5]) == nil  { d6.backgroundColor = .calendBackCollor; d6.layer.borderWidth = 0}
//            if ar1[5] == "" { d6.backgroundColor = .clear; d6.layer.borderWidth = 0 }
//            
//            (d7.text = ar1[6]) ; if Int(ar1[6]) == nil  { d7.backgroundColor = .calendBackCollor; d7.layer.borderWidth = 0}
//            if ar1[6] == "" { d7.backgroundColor = .clear; d7.layer.borderWidth = 0 }
//            
//            if labelMouth.text == "ФЕВРАЛЬ" {
//                if ar1[6] == "28" {
//                    
//                }
//            }
//        }
//        
//
//
//        switch count {  // каунт - это число дней в неделе - в строке (визуально)
//            
//        case 7:
//            daySet()
//            for i in arrayDayWeek { stack.addArrangedSubview(i)  }
//
//        case 1: // если в недели 1 день то первые 6 скрыты
//            daySet()
//            for i in arrayDayWeek {  stack.addArrangedSubview(i)  }
//            
//        case 2:
//            daySet()
//            for i in arrayDayWeek {
//                stack.addArrangedSubview(i)
//            }
//            
//        case 3:
//            daySet()
//            for i in arrayDayWeek {
//                stack.addArrangedSubview(i)
//            }
//        case 4:
//            
//            daySet()
//            for i in arrayDayWeek {
//                stack.addArrangedSubview(i)
//            }
//        case 5:
//            daySet()
//            for i in arrayDayWeek {
//                stack.addArrangedSubview(i)
//            }
//            
//        case 6:
//            daySet()
//            for i in arrayDayWeek {
//                stack.addArrangedSubview(i)
//            }
//            
//        default:
//            d1.isHidden = true
//            d2.isHidden = true
//            d3.isHidden = true
//            d4.isHidden = true
//            d5.isHidden = true
//            d6.isHidden = true
//            d7.isHidden = true
//            print("проблема со свитч в calendarcellvc in func createHorizStack!")
//            
//            for i in arrayDayWeek {
//                stack.addArrangedSubview(i)
//            }
//        }
//        return stack
//    }
//    
//    // беру iz из массива элементы нужного диапазона индекса и помещает в другой масс
//    func sortAr(numb1: Int, numb2: Int, arrAll: [String]) -> [String] {
//        var arrRez = [String]()
//        guard numb1 >= 0, numb2 < arrAll.count, numb1 <= numb2 else {
//            return arrRez
//        }
//        arrRez = Array(arrAll[numb1...numb2])
//        return arrRez
//    }
//    
////    //MARK:  все что относится к заметке
//    func settNote() {
//        
//        //MARK: лейбл заметка
//        var labelNotes = UILabel()
//        labelNotes = factoryLabels.labelButton(addView: mainViewCell)
//        labelNotes.topAnchor.constraint(equalTo: mainViewCell.topAnchor, constant: 440).isActive = true
//        labelNotes.text = "Заметка на текущий месяц"
//        labelNotes.backgroundColor = .clear
//        labelNotes.textColor = .black
//        
//    
//        
//        //MARK: текст вью заметки
//        textView.translatesAutoresizingMaskIntoConstraints = false
//        contentView.addSubview(textView)
//        textView.textColor = .black
//        textView.backgroundColor = .white
//        textView.font = .systemFont(ofSize: 16, weight: .regular)
//        textView.layer.cornerRadius = 10
//        textView.clipsToBounds = true
//        textView.delegate = self
//        textView.textContainerInset = UIEdgeInsets(top: 5, left: 5, bottom: 5, right: 5)
//        textView.setContentCompressionResistancePriority(.required, for: .vertical)
//        textView.isScrollEnabled = false
//        textView.textContainer.maximumNumberOfLines = 0
//
//        textView.topAnchor.constraint(equalTo: mainViewCell.topAnchor, constant: 470).isActive = true
//        textView.leadingAnchor.constraint(equalTo: mainViewCell.leadingAnchor, constant: 10).isActive = true
//        textView.trailingAnchor.constraint(equalTo: mainViewCell.trailingAnchor, constant: -10).isActive = true
//        textView.bottomAnchor.constraint(equalTo: mainViewCell.bottomAnchor, constant: -20).isActive = true
// 
//    }
//    
//    //MARK: контроль вводимых данных в текст поле
//    func textViewDidChange(_ textView: UITextView) {
//        ////м000000
//        // Обновите высоту textView
//        let size = textView.sizeThatFits(CGSize(width: textView.frame.width, height: .infinity))
//        textView.heightAnchor.constraint(equalToConstant: size.height).isActive = true
//        
//        // Получите доступ к UITableView и обновите высоту ячейки
//        if let tableView = self.superview as? UITableView {
//            if tableView.indexPath(for: self) != nil {
//                tableView.beginUpdates()
//                tableView.endUpdates()
//            }
//        }
//    
//    ////000000
//        
//        let text = textView.text ?? ""
//        
//        let numberOfLines = text.components(separatedBy: .newlines).count
//        
//        if numberOfLines > 9 {
//            let lines = text.components(separatedBy: .newlines)
//            let limitedText = lines.prefix(9).joined(separator: "\n")
//            textView.text = limitedText
//            textView.selectedTextRange = textView.textRange(from: textView.endOfDocument, to: textView.endOfDocument)
//        }
//        
//        let attributedString = NSMutableAttributedString(string: text)
//        
//        // Устанавливаем базовые атрибуты для всего текста
//        let attributes: [NSAttributedString.Key: Any] = [
//            .font: UIFont.systemFont(ofSize: 16),
//            .foregroundColor: UIColor.black
//        ]
//        attributedString.addAttributes(attributes, range: NSRange(location: 0, length: attributedString.length))
//        
//        // Паттерн для поиска цифр
//        let pattern = "[0-9]"
//        let regex = try? NSRegularExpression(pattern: pattern)
//        
//        // Нахождение совпадений
//        let matches = regex?.matches(in: text, range: NSRange(location: 0, length: text.count))
//        
//        for match in matches ?? [] {
//            attributedString.addAttribute(.foregroundColor, value: UIColor.blue, range: match.range) // Цвет для цифр
//            attributedString.addAttribute(.font, value: UIFont.boldSystemFont(ofSize: 16), range: match.range) // Шрифт для цифр
//        }
//        
//    
//        
//        textView.attributedText = attributedString
//        
//    
//                // Проверяем, если количество строк больше 10
//        if numberOfLines > 10 {
//            // Получаем текст до 10 (последней строки)
//            let lines = text.components(separatedBy: .newlines)
//            let limitedText = lines.prefix(10).joined(separator: "\n")
//            textView.text = limitedText
//            
//            // Устанавливаем курсор в конец текста
//            textView.selectedTextRange = textView.textRange(from: textView.endOfDocument, to: textView.endOfDocument)
//            
//        }
//    }
//
//
//    
//}
//
//
//
//extension CalendarCellVC {
//    // MARK: -  жест нажатие для скрытия клавиатуры (при нажатии на любое место экрана)
//    func hideKeyBoard() {
//        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
//        tapGesture.cancelsTouchesInView = false
//        contentView.addGestureRecognizer(tapGesture)
//    }
//    
//    @objc func hideKeyboard() {
//        UIView.animate(withDuration: 0.6 ) {
//            self.contentView.endEditing(true)
//        }
//       }
//    
//    
//    
//  
//    
//}

