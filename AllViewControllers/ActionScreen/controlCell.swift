//
//  controlCell.swift
//  Empire
//
//  Created by Евгений Черников on 04.02.2025.
//

import Foundation
import UIKit

protocol UpInterfaceControlVC: AnyObject {
    func upControlVC()
    func downControlVC()
}

class ControlCell: UITableViewCell, UITextViewDelegate {
    
    private let manager = ManagerCoreData.shared
    
    var index: IndexPath!      // индекс конкретной ячейки внутри выбранной сущности
    var indexFinal: IndexPath! // индекс самой сущности
    
    
    weak var delegate: UpInterfaceControlVC?
    
    var tenantData: DataTenants?
    
    var arrayInfo = ["","","","","","","","","","","","","","","",""]
    
    
    private let factoryUiview = FactoryUiview()
    private let factoryLabels = FactoryLabels()
    private let factoryTextView = FactoryTextView()
    private let changeCollorTextOfTap = ChangeCollorTextOfTap()
    
    
    var topLab  = UILabel()
    var dataRentData = UITextView()
    var dataRentDataBut = UILabel()
    var dataCommunValue = UITextView()
    var dataCommunBut = UILabel()
    
    var rentSumma = UITextView()
    var comunSumma = UITextView()
    
    // холод 1
    var coldOneValue = UITextView()
    var coldOneVolume = UITextView()
    // горяч 1
    var heatOneValue = UITextView()
    var heatOneVolume = UITextView()
    // холод 2
    var coldTwoValue = UITextView()
    var coldTwoVolume = UITextView()
    // горяч 2
    var heatTwoValue = UITextView()
    var heatTwoVolume = UITextView()
    
    var countControl = UILabel()
    
    var activeTextField: UITextView?
    
    var arrayUpdate = [DataTenants]()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.backgroundColor = .white
        
 
        loadData()
        
        allMethods()
        upTextForKeyboard()
        DispatchQueue.main.async {
            self.setCollor ()
            
        }
    
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func loadData() {
        let arrayBase = manager.dataTenantM
        arrayUpdate = arrayBase /// создал копию из базы данных
    }
    
   func allMethods() {
       
       //MARK: зеленое вью
       let mainView = factoryUiview.createBackView3(addView: contentView)
       mainView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 5).isActive = true
       mainView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -5).isActive = true
       mainView.backgroundColor = .darkGrenCollor
       
       //MARK: топ лейбл
        topLab = factoryLabels.labelTop2(addView: mainView, topY: 5, collor: .white, size: 22, back: .clear , txt: "Февраль")
      // topLab.centerXAnchor.constraint(equalTo: mainView.centerXAnchor).isActive = true
       topLab.numberOfLines = 4
       topLab.leadingAnchor.constraint(equalTo: mainView.leadingAnchor, constant: 10).isActive = true
       topLab.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -10).isActive = true
       
       //MARK: left лейблs
       let dataRent = factoryLabels.labelParametrsControl(addView: mainView, text1: "Дата аренды:".loc(), wight: 280)
       dataRent.topAnchor.constraint(equalTo: topLab.bottomAnchor, constant: 10).isActive = true
       
       let summRent = factoryLabels.labelParametrsControl(addView: mainView, text1: "Сумма аренды:".loc(), wight: 280)
       summRent.topAnchor.constraint(equalTo: dataRent.bottomAnchor, constant: 10).isActive = true
       
       let dataCommun =  factoryLabels.labelParametrsControl(addView: mainView, text1: "Дата ЖКХ:".loc(), wight: 280)
       dataCommun.topAnchor.constraint(equalTo: summRent.bottomAnchor, constant: 10).isActive = true
       dataCommun.textColor = .white
       
       let summComun = factoryLabels.labelParametrsControl(addView: mainView, text1: "Сумма ЖКХ:".loc(), wight: 280)
       summComun.topAnchor.constraint(equalTo: dataCommun.bottomAnchor, constant: 10).isActive = true
       summComun.textColor = .white
       
       let labelMiddle =  factoryLabels.labelParametrsControl(addView: mainView, text1: "Показания счетчиков".loc(), wight: 280)
       labelMiddle.topAnchor.constraint(equalTo: summComun.bottomAnchor, constant: 10).isActive = true
       labelMiddle.textColor = .white
       
       let cold1 =  factoryLabels.labelParametrsControl(addView: mainView, text1: "Холод.1                              объем".loc(), wight: 280)
       cold1.topAnchor.constraint(equalTo: labelMiddle.bottomAnchor, constant: 10).isActive = true
       
       let heat1 =  factoryLabels.labelParametrsControl(addView: mainView, text1: "Горяч.1                               объем".loc(), wight: 280)
       heat1.topAnchor.constraint(equalTo: cold1.bottomAnchor, constant: 10).isActive = true
       
       let cold2 =  factoryLabels.labelParametrsControl(addView: mainView, text1: "Холод.2                             объем".loc(), wight: 280)
       cold2.topAnchor.constraint(equalTo: heat1.bottomAnchor, constant: 10).isActive = true

       let heat2 =  factoryLabels.labelParametrsControl(addView: mainView, text1: "Горяч.2                              объем".loc(), wight: 280)
       heat2.topAnchor.constraint(equalTo: cold2.bottomAnchor, constant: 10).isActive = true
       
       let middDown = factoryLabels.labelParametrsControl(addView: mainView, text1: "Статус счетчиков:".loc(), wight: 280)
       middDown.topAnchor.constraint(equalTo: heat2.bottomAnchor, constant: 10).isActive = true
       middDown.bottomAnchor.constraint(equalTo: mainView.bottomAnchor, constant: -25).isActive = true
       
       //MARK: text fieldS
       
       //дата аренды
       dataRentData = factoryTextView.make2(addView: mainView, text: "0", height: 30, lines: 1)
       dataRentData.centerYAnchor.constraint(equalTo: dataRent.centerYAnchor).isActive = true
       dataRentData.leadingAnchor.constraint(equalTo: dataRent.leadingAnchor, constant: 150).isActive = true
       dataRentData.widthAnchor.constraint(equalToConstant: 120).isActive = true
       dataRentData.delegate = self
       dataRentData.keyboardType = .numberPad
       
       //сумма аренды
       rentSumma = factoryTextView.make2(addView: mainView, text: "0", height: 30, lines: 1)
       rentSumma.centerYAnchor.constraint(equalTo: summRent.centerYAnchor).isActive = true
       rentSumma.leadingAnchor.constraint(equalTo: dataRent.leadingAnchor, constant: 150).isActive = true
       rentSumma.widthAnchor.constraint(equalToConstant: 120).isActive = true
       rentSumma.delegate = self
       
       dataRentDataBut = factoryLabels.make22(addView: mainView, text: "не оплачено".loc(), height: 30)
       dataRentDataBut.centerYAnchor.constraint(equalTo: dataRent.centerYAnchor).isActive = true
       dataRentDataBut.leadingAnchor.constraint(equalTo: dataRentData.trailingAnchor, constant: 5).isActive = true
       dataRentDataBut.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -5).isActive = true
       dataRentDataBut.textAlignment = .center
       
       // дата коммунальных
       dataCommunValue = factoryTextView.make2(addView: mainView, text: "0", height: 30, lines: 1)
       dataCommunValue.centerYAnchor.constraint(equalTo: dataCommun.centerYAnchor).isActive = true
       dataCommunValue.leadingAnchor.constraint(equalTo: dataRent.leadingAnchor, constant: 150).isActive = true
       dataCommunValue.widthAnchor.constraint(equalToConstant: 120).isActive = true
       dataCommunValue.delegate = self
       dataCommunValue.backgroundColor = .white.withAlphaComponent(0.8)
       dataCommunValue.keyboardType = .numberPad
       
       //сумма  коммунальных жкх
       comunSumma = factoryTextView.make2(addView: mainView, text: "0", height: 30, lines: 1)
       comunSumma.centerYAnchor.constraint(equalTo: summComun.centerYAnchor).isActive = true
       comunSumma.leadingAnchor.constraint(equalTo: dataRent.leadingAnchor, constant: 150).isActive = true
       comunSumma.widthAnchor.constraint(equalToConstant: 120).isActive = true
       comunSumma.delegate = self
       comunSumma.backgroundColor = .white.withAlphaComponent(0.8)
       
       dataCommunBut = factoryLabels.make22(addView: mainView, text: "не оплачено".loc(), height: 30)
       dataCommunBut.centerYAnchor.constraint(equalTo: dataCommun.centerYAnchor).isActive = true
       dataCommunBut.leadingAnchor.constraint(equalTo: dataCommunValue.trailingAnchor, constant: 5).isActive = true
       dataCommunBut.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -5).isActive = true
       dataCommunBut.textAlignment = .center
       
       //холод 1
       coldOneValue = factoryTextView.make2(addView: mainView, text: "0", height: 30, lines: 1)
       coldOneValue.centerYAnchor.constraint(equalTo: cold1.centerYAnchor).isActive = true
       coldOneValue.leadingAnchor.constraint(equalTo: dataRent.leadingAnchor, constant: 75).isActive = true
       coldOneValue.widthAnchor.constraint(equalToConstant: 115).isActive = true
       coldOneValue.delegate = self
       coldOneValue.isScrollEnabled = false
       
       coldOneVolume = factoryTextView.make2(addView: mainView, text: "0", height: 30, lines: 1)
       coldOneVolume.centerYAnchor.constraint(equalTo: cold1.centerYAnchor).isActive = true
       coldOneVolume.leadingAnchor.constraint(equalTo: coldOneValue.trailingAnchor, constant: 80).isActive = true
       coldOneVolume.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -5).isActive = true
       coldOneVolume.delegate = self
       coldOneVolume.isScrollEnabled = false
       
       //горяч 1
       heatOneValue = factoryTextView.make2(addView: mainView, text: "0", height: 30, lines: 1)
       heatOneValue.centerYAnchor.constraint(equalTo: heat1.centerYAnchor).isActive = true
       heatOneValue.leadingAnchor.constraint(equalTo: dataRent.leadingAnchor, constant: 75).isActive = true
       heatOneValue.widthAnchor.constraint(equalToConstant: 115).isActive = true
       heatOneValue.delegate = self
       heatOneValue.isScrollEnabled = false
       
       heatOneVolume = factoryTextView.make2(addView: mainView, text: "0", height: 30, lines: 1)
       heatOneVolume.centerYAnchor.constraint(equalTo: heat1.centerYAnchor).isActive = true
       heatOneVolume.leadingAnchor.constraint(equalTo: heatOneValue.trailingAnchor, constant: 80).isActive = true
       heatOneVolume.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -5).isActive = true
       heatOneVolume.delegate = self
       heatOneVolume.isScrollEnabled = false
       
       //холод 2
       coldTwoValue = factoryTextView.make2(addView: mainView, text: "0", height: 30, lines: 1)
       coldTwoValue.centerYAnchor.constraint(equalTo: cold2.centerYAnchor).isActive = true
       coldTwoValue.leadingAnchor.constraint(equalTo: dataRent.leadingAnchor, constant: 75).isActive = true
       coldTwoValue.widthAnchor.constraint(equalToConstant: 115).isActive = true
       coldTwoValue.delegate = self
       coldTwoValue.isScrollEnabled = false
       
       coldTwoVolume = factoryTextView.make2(addView: mainView, text: "0", height: 30, lines: 1)
       coldTwoVolume.centerYAnchor.constraint(equalTo: cold2.centerYAnchor).isActive = true
       coldTwoVolume.leadingAnchor.constraint(equalTo: coldTwoValue.trailingAnchor, constant: 80).isActive = true
       coldTwoVolume.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -5).isActive = true
       coldTwoVolume.delegate = self
       coldTwoVolume.isScrollEnabled = false
       
       //горяч 2
       heatTwoValue = factoryTextView.make2(addView: mainView, text: "0", height: 30, lines: 1)
       heatTwoValue.centerYAnchor.constraint(equalTo: heat2.centerYAnchor).isActive = true
       heatTwoValue.leadingAnchor.constraint(equalTo: dataRent.leadingAnchor, constant: 75).isActive = true
       heatTwoValue.widthAnchor.constraint(equalToConstant: 115).isActive = true
       heatTwoValue.delegate = self
       heatTwoValue.isScrollEnabled = false
       
       heatTwoVolume = factoryTextView.make2(addView: mainView, text: "0", height: 30, lines: 1)
       heatTwoVolume.centerYAnchor.constraint(equalTo: heat2.centerYAnchor).isActive = true
       heatTwoVolume.leadingAnchor.constraint(equalTo: heatTwoValue.trailingAnchor, constant: 80).isActive = true
       heatTwoVolume.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -5).isActive = true
       heatTwoVolume.delegate = self
       heatTwoVolume.isScrollEnabled = false
       
       //показ счетчиков
       countControl = factoryLabels.make22(addView: mainView, text: "не получены".loc(), height: 30)
       countControl.centerYAnchor.constraint(equalTo: middDown.centerYAnchor).isActive = true
       countControl.leadingAnchor.constraint(equalTo: heatTwoValue.trailingAnchor, constant: 0).isActive = true
       countControl.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -5).isActive = true
       countControl.textAlignment = .center
       
       // жесты нажатия
       print("ширина экрана = \(contentView.frame.width)")
       // дата аренды
       dataRentDataBut.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(dataRentDataButTap)))
       dataRentDataBut.font = .systemFont(ofSize: 12, weight: .regular)
       
       // дата жкх
       dataCommunBut.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(ddataCommunButTap)))
       dataCommunBut.font = .systemFont(ofSize: 12, weight: .regular)
       
       // получены ли показания
       countControl.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(countControlTap)))
//       countControl.font = .systemFont(ofSize: 12, weight: .regular)
       
       
    }
    
    func setCollor () {
        changeCollorTextOfTap.changeCollorTextOfTap2(textView: dataRentDataBut, text1: "не оплачено".loc(), collor1: .calendBackCollor , text2: "оплачено".loc(), collor2: .nameObjectCollor)
        
        changeCollorTextOfTap.changeCollorTextOfTap2(textView: dataCommunBut, text1: "не оплачено".loc(), collor1: .calendBackCollor , text2: "оплачено".loc(), collor2: .nameObjectCollor)
        
        changeCollorTextOfTap.changeCollorTextOfTap2(textView: countControl, text1: "не получены".loc(), collor1: .calendBackCollor , text2: "получены".loc(), collor2: .nameObjectCollor)
        
       
    }
    
    

    
    // Метод для получения данных
    func getData() -> [String]? {
        
        
        arrayInfo[0] = topLab.text ?? ""
        arrayInfo[1] = dataRentDataBut.text ?? ""
        arrayInfo[2] = dataCommunBut.text ?? ""
        arrayInfo[3] = countControl.text ?? ""
        arrayInfo[4] = rentSumma.text ?? ""
        arrayInfo[5] = dataRentData.text ?? ""
        arrayInfo[6] = comunSumma.text ?? ""
        arrayInfo[7] = dataCommunValue.text ?? ""
        arrayInfo[8] = coldOneValue.text ?? ""
        arrayInfo[9] = coldOneVolume.text ?? ""
        arrayInfo[10] = heatOneValue.text ?? ""
        arrayInfo[11] = heatOneVolume.text ?? ""
        arrayInfo[12] = coldTwoValue.text ?? ""
        arrayInfo[13] = coldTwoVolume.text ?? ""
        arrayInfo[14] = heatTwoValue.text ?? ""
        arrayInfo[15] = heatTwoVolume.text ?? ""
        
        return arrayInfo
    }
       
       

      
        
    
    
    
    func upTextForKeyboard(){
        //MARK: при поднятия ленты текст поля от клавиатуры
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        //MARK: при опускании ленты текст поля от клавиатуры
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    //MARK: получает от делегата uitexview активное текст поле
    func textViewDidBeginEditing(_ textView: UITextView) {
        activeTextField = textView
    }

    func textViewDidEndEditing(_ textView: UITextView) {
        activeTextField = nil
    }
    
    
    //наблюдатели за клавиатурой
    @objc func keyboardWillShow(_ notification: Notification) {
        
        if activeTextField != nil {
            delegate?.upControlVC()
        }
    }
//    
    @objc func keyboardWillHide(_ notification: Notification) {
      
        if activeTextField != nil {
            
            /// здесь нужно высчитать поле объем
            DispatchQueue.main.async {
                self.manager.fetchAllTennants()
                self.calculateValue()
                print("был вызов1!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
              
            }
            DispatchQueue.main.async {
                self.apdateData()
            }
            
            manager.fetchAllTennants()
            
         
            delegate?.downControlVC()
            ////  ТУТ СОХРАНЮ ДАННЫЕ
            /// DispatchQueue.main.async {
        }
    }
  
    
    
    func calculateValue() {
        if index[1] != 0 {
            manager.fetchAllTennants()
       //     print("перовый qqq \(String(describing: index[1]))")      // ячейка контроля
       //     print("второй qqqq \(String(describing: indexFinal[0]))") // номер из событий
            
            let y = Double(coldOneValue.text/*manager.dataTenantM[indexFinal[0]].controlInfoArray?[index.row][8]*/ ?? "1") ?? 0.00 // текущией ячейки данные
            let x = Double(manager.dataTenantM[indexFinal[0]].controlInfoArray?[index.row - 1][8] ?? "1") ?? 0.00 // предыдущей ячейки данные
            let z = y - x
            let result1 = String(format: "%.3f", z)
            y == 0 ? (coldOneVolume.text = String(0)) : (coldOneVolume.text = result1)
            
            
    //        print("посмотри на сам объект \(manager.dataTenantM[indexFinal[0]])")
            
            let y2 = Double(heatOneValue.text/*manager.dataTenantM[indexFinal[0]].controlInfoArray?[index.row][10]*/ ?? "1") ?? 0.00 // текущией ячейки данные
            let x2 = Double(manager.dataTenantM[indexFinal[0]].controlInfoArray?[index.row - 1][10] ?? "1") ?? 0.00 // предыдущей ячейки данные
            let z2 = y2 - x2
            let result2 = String(format: "%.3f", z2)
            y2 == 0 ? (heatOneVolume.text = String(0)) : (heatOneVolume.text = result2)
            
            
            let y3 = Double(coldTwoValue.text/*manager.dataTenantM[indexFinal[0]].controlInfoArray?[index.row][12]*/ ?? "1") ?? 0.00 // текущией ячейки данные
            let x3 = Double(manager.dataTenantM[indexFinal[0]].controlInfoArray?[index.row - 1][12] ?? "1") ?? 0.00 // предыдущей ячейки данные
            let z3 = y3 - x3
            let result3 = String(format: "%.3f", z3)
            y3 == 0 ? (coldTwoVolume.text = String(0)) : (coldTwoVolume.text = result3)
            
            
            let y4 = Double(heatTwoValue.text/*manager.dataTenantM[indexFinal[0]].controlInfoArray?[index.row][14]*/ ?? "1") ?? 0.00 // текущией ячейки данные
            let x4 = Double(manager.dataTenantM[indexFinal[0]].controlInfoArray?[index.row - 1][14] ?? "1") ?? 0.00 // предыдущей ячейки данные
            let z4 = y4 - x4
            let result4 = String(format: "%.3f", z4)
            y4 == 0 ? (heatTwoVolume.text = String(0)) : (heatTwoVolume.text = result4)
            
//            print("trtrtrtrtrt =   \(String(describing: y))")
//            print("xxxxxxxxxxx =   \(String(describing: x))")
//            print("rezalt -=   =   \(String(describing: z))")
        }
    }
    
    
}

extension ControlCell {
    
    
    func apdateData() {
        //   print("нажал 1 созранил =  =  \(String(describing: index))")
        //   print(" данные из ячейки гет \(String(describing: getData()))")
        if manager.dataObjectM.count != 0{
            //       print("финальный в конце \(indexFinal[0])")
      //      print("все данные - гляну = \(String(describing: manager.dataTenantM[indexFinal[0]].controlInfoArray?[index[1]]))") // так я знаю какой элемент нужно перезаписать в базе данных
            // смысл следуюзий
            // полность копирую всю сущность
            // потом беру и заменяю нужную чать которую нужно заменить
            // и потом пересохраняю полностью переделанный массив в базу
            arrayUpdate[indexFinal[0]].controlInfoArray?[index[1]] = getData() ?? []  /// ПЕРЕЗАПИСАЛ НУЖНУЮ ЧАСТЬ ИЗ БАЗЫ ДАННЫХ
       ///     arrayUpdate /// ТЕПЕРЬ ОН ХРАНИТ ТО НА ЧТО НУЖНО ПЕРЕЗАПИСАТЬ
            tenantData?.updateTenant2(upnumbObjectTen: arrayUpdate[indexFinal[0]].numbObjectTen ?? "",
                                      upsurnameTen: arrayUpdate[indexFinal[0]].surnameTen ?? "",
                                      upnameTen: arrayUpdate[indexFinal[0]].nameTen ?? "",
                                      uppatronymicTen: arrayUpdate[indexFinal[0]].patronymicTen ?? "",
                                      uptelephone1Ten: arrayUpdate[indexFinal[0]].telephone1Ten ?? "",
                                      uptelNameNumber2: arrayUpdate[indexFinal[0]].telNameNumber2 ?? "",
                                      uptelNumb2: arrayUpdate[indexFinal[0]].telNumb2 ?? "",
                                      updepositTen: arrayUpdate[indexFinal[0]].depositTen ?? "",
                                      upanimalTen: arrayUpdate[indexFinal[0]].animalTen ?? "",
                                      upcontractNuber: arrayUpdate[indexFinal[0]].contractNuber ?? "",
                                      update1Contract: arrayUpdate[indexFinal[0]].date1Contract ?? "",
                                      update2Contract: arrayUpdate[indexFinal[0]].date2Contract ?? "",
                                      uprentSumm: arrayUpdate[indexFinal[0]].rentSumm ?? "",
                                      uppaymentDateRent: arrayUpdate[indexFinal[0]].paymentDateRent ?? "",
                                      upnoteTenant: arrayUpdate[indexFinal[0]].noteTenant ?? "",
                                      upcontrolInfoArray: arrayUpdate[indexFinal[0]].controlInfoArray ?? [[]])

        }
    }
    
    
    // жест дата аренды
    @objc  func dataRentDataButTap() {
        // Запуск вибрации
        let generator = UIImpactFeedbackGenerator(style: .rigid)
        generator.impactOccurred()
        changeCollorTextOfTap.changeCollorTextOfTap(textView: dataRentDataBut, text1: "оплачено".loc(), collor1: .calendBackCollor , text2: "не оплачено".loc(), collor2: .nameObjectCollor)
        ////  ТУТ СОХРАНЮ ДАННЫЕ
        apdateData()
    }
    
    // жест дата жкх
    @objc  func ddataCommunButTap() {
        // Запуск вибрации
        let generator = UIImpactFeedbackGenerator(style: .rigid)
        generator.impactOccurred()
        changeCollorTextOfTap.changeCollorTextOfTap(textView: dataCommunBut, text1: "оплачено".loc(), collor1: .calendBackCollor , text2: "не оплачено".loc(), collor2: .nameObjectCollor)
        ////  ТУТ СОХРАНЮ ДАННЫЕ
        apdateData()
       
    }
    
    // жест получены ли показания
    @objc  func countControlTap() {
        // Запуск вибрации
        let generator = UIImpactFeedbackGenerator(style: .rigid)
        generator.impactOccurred()
        changeCollorTextOfTap.changeCollorTextOfTap(textView: countControl, text1: "получены".loc(), collor1: .calendBackCollor , text2: "не получены".loc(), collor2: .nameObjectCollor)
        ////  ТУТ СОХРАНЮ ДАННЫe
        apdateData()
        
    }
    
    func textViewDidChange(_ textView: UITextView) {
        // Проверяем, является ли это текстовое поле полем для даты
        if textView == dataRentData || textView == dataCommunValue {
            // Получаем текущее значение текста
            let currentText = textView.text ?? ""
            // Удаляем все символы, кроме цифр
            let digits = currentText.replacingOccurrences(of: "[^0-9]", with: "", options: .regularExpression)
            
            // Проверяем длину и добавляем маску
            var formattedString = ""
            for (index, character) in digits.enumerated() {
                if index == 2 {
                    formattedString.append(".")
                } else if index == 4 {
                    formattedString.append(".")
                } else if index == 6 {
                    formattedString.append("г.")
                }
                formattedString.append(character)
            }
            
            
            // Ограничиваем длину до 8 символов (ДД.ММ.ГГ)
            if formattedString.count > 10 {
                formattedString = String(formattedString.prefix(10))
            }
            
            // Обновляем текстовое поле
            if textView.text != formattedString {
                textView.text = formattedString
                // Прокручиваем текстовое поле к концу
                let range = NSRange(location: formattedString.count, length: 0)
                textView.scrollRangeToVisible(range)
            }
        }
    }
    
}
