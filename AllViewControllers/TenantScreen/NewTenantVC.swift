//
//  NewTenantViewController.swift
//  Empire
//
//  Created by Евгений Черников on 12.01.2025.
//

import UIKit
import CoreData

class NewTenantViewController: BaseViewController, UIPickerViewDelegate, UIPickerViewDataSource, UIScrollViewDelegate, UITextViewDelegate {
    
    private let manager = ManagerCoreData.shared // менеджер имеет доступ ко  всем данныем
    var tenantData: DataTenants?
    
    var persistentContainer: NSPersistentContainer?
    
    var activeTextField: UITextView?
    
    private let modelData = ModelData()
    
    private let factoryUiview = FactoryUiview()
    private let factoryButton = FactoryButton()
    private let factoryTextView = FactoryTextView()
    private let factoryLabels = FactoryLabels()
    
    private let changeCollorTextOfTap = ChangeCollorTextOfTap()
    
    var object = UITextView()
    var surname = UITextView()
    var name = UITextView()
    var patronymic = UITextView()
    var numberPhone = UITextView()
    var numberPhone2 = UITextView()
    var numberPhone3 = UITextView()
    var deposit = UITextView()
    var animals =  UILabel()
    var numberContract = UITextView()
    var dataContract = UITextView()
    var dataContract2 = UITextView()
    var rent = UITextView()
    var dataPyment = UITextView()
    var note = UITextView()
    
    var soursePicker: [String] = []
    let myPickerView = UIPickerView()
    let toolbar = UIToolbar()
    var selectedValue: String = ""
    
    private let scrollAll = UIScrollView()
    private var contentView = UIView()
    private var mainView = UIView()
    var topConstrMain = NSLayoutConstraint()
    var botConstrMain = NSLayoutConstraint()
    
    private var btnBack  = UIButton()
    //    private let pickerData1 = UIPickerView()
    //    private let pickerData2 = UIPickerView()
    //    let toolbar2 = UIToolbar()
    
    var arrayInfoControl = [[String]]()
    
    //
    //    var days: [String] = []
    //    var months: [String] = []
    //    var years: [String] = []
    
    
    //MARK: V I E W - D I D L O A D
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        setupAllObject()
        hideKeyBoard()
        swipeRight()
        //     setupDateComponents() ///0
        upTextForKeyboard()
    }
    
    override func viewWillAppear(_ animated: Bool) {  // обновление данных перед появлением экрана
        manager.fetchAllTennants()
        
    }
    
    func saveAllDataTenant() {
        
        let date1 = String(self.dataContract.text.prefix(8))
        let date2 = String(self.dataContract2.text.prefix(8))
        // тут нужна функция которая создаст массив на основе дат начала и окончания договора
    //    print("дата 1 = \(date1) дата 2 = \(date2)")
        
        self.arrayInfoControl = modelData.calculateDateDifference(startDateString: date1, endDateString: date2) ?? [[""]]
        
        
        if self.tenantData == nil { // если данных нет то сохранить по первой
            self.manager.addNewTenant(newnumbObjectTen: self.object.text ?? "q1",
                                      newsurnameTen: self.surname.text ?? "q2",
                                      newnameTen: self.name.text ?? "q3",
                                      newpatronymicTen: self.patronymic.text ?? "q4",
                                      newtelephone1Ten: self.numberPhone.text ?? "q5",
                                      newtelephone2Ten: self.numberPhone2.text ?? "q6",
                                      newtelNumb2: self.numberPhone3.text ?? "q7",
                                      newdepositTen: self.deposit.text ?? "q8",
                                      newanimalTen: self.animals.text ?? "q9",
                                      newcontractNuber: self.numberContract.text ?? "q10",
                                      newdate1Contract: self.dataContract.text ?? "q11",
                                      newdate2Contract: self.dataContract2.text ?? "q12",
                                      newrentSumm: self.rent.text ?? "q13",
                                      newpaymentDateRent: self.dataPyment.text ?? "q14",
                                      newnoteTen: self.note.text ?? "q15",
                                      newcontrolInfoArray: self.arrayInfoControl,
                                      newnoteControl: " ")
        } else { // но если данные есть то перезаписать
            self.tenantData?.updateTenant(upnumbObjectTen: self.object.text ?? "q16",
                                          upsurnameTen: self.surname.text ?? "q17",
                                          upnameTen: self.name.text ?? "q18",
                                          uppatronymicTen: self.patronymic.text ?? "q19",
                                          uptelephone1Ten: self.numberPhone.text ?? "q20",
                                          uptelNameNumber2: self.numberPhone2.text ?? "q21",
                                          uptelNumb2: self.numberPhone3.text ?? "q22",
                                          updepositTen: self.deposit.text ?? "q23",
                                          upanimalTen: self.animals.text ?? "q24",
                                          upcontractNuber: self.numberContract.text ?? "q25",
                                          update1Contract: self.dataContract.text ?? "q26",
                                          update2Contract: self.dataContract2.text ?? "q27",
                                          uprentSumm: self.rent.text ?? "q28",
                                          uppaymentDateRent: self.dataPyment.text ?? "q29",
                                          upnoteTenant: self.note.text ?? "q30")
            /// НЕ ОБНОВЛЯЮ ДАННЫЕ controlInfoArray [Data]
        }
    }
    
    //действие кнопка назад
    @objc func backVCTop() {
        // Запуск вибрации
        let generator = UIImpactFeedbackGenerator(style: .rigid)
        generator.impactOccurred()
        self.navigationController?.popViewController(animated: true)
    }
    
    private func setupAllObject(){
        
        //кнопка назад
        btnBack =  factoryButton.buttonBack(addView: view, text: "назад".loc())
        btnBack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 5).isActive = true
        btnBack.topAnchor.constraint(equalTo: view.topAnchor, constant: 60).isActive = true
        btnBack.addTarget(self, action: #selector(backVCTop), for: .touchUpInside)
        
        let topLab = factoryLabels.labelTop2(addView: view)
        topLab.text = "Н О В Ы Й  А Р Е Н Д А Т О Р".loc()
        topLab.leadingAnchor.constraint(equalTo: btnBack.trailingAnchor, constant: 10).isActive = true
        topLab.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10).isActive = true
        
  
        
        //MARK:  кнопка
        let button = factoryButton.button2(addSub: view, text: "Сохранить".loc())
        button.addTarget(self, action: #selector(tapBut), for: .touchUpInside)
        button.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -40).isActive = true
        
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
        mainView.heightAnchor.constraint(equalToConstant: 700).isActive = true
        
        //MARK:  лейблы
        let labNumberObject = factoryLabels.labelParametrs2(addView: mainView, text1: "Объект:".loc())
        labNumberObject.topAnchor.constraint(equalTo: mainView.topAnchor, constant: 15).isActive = true
        labNumberObject.font = .systemFont(ofSize: 18, weight: .heavy)
        
        let labAdress = factoryLabels.labelParametrs2(addView: mainView, text1: "Фамилия:".loc())
        labAdress.topAnchor.constraint(equalTo: labNumberObject.bottomAnchor, constant: 18).isActive = true
        labAdress.font = .systemFont(ofSize: 18, weight: .heavy)
        
        let labFloor = factoryLabels.labelParametrs2(addView: mainView, text1: "Имя:".loc())
        labFloor.topAnchor.constraint(equalTo: labAdress.bottomAnchor, constant: 18).isActive = true
        labFloor.font = .systemFont(ofSize: 18, weight: .heavy)
        
        let labNumberFlat = factoryLabels.labelParametrs2(addView: mainView, text1: "Отчество:".loc())
        labNumberFlat.topAnchor.constraint(equalTo: labFloor.bottomAnchor, constant: 18).isActive = true
        labNumberFlat.font = .systemFont(ofSize: 18, weight: .heavy)
        
        let labTypeObject = factoryLabels.labelParametrs2(addView: mainView, text1: "Телефон:".loc())
        labTypeObject.topAnchor.constraint(equalTo: labNumberFlat.bottomAnchor, constant: 18).isActive = true
        labTypeObject.font = .systemFont(ofSize: 18, weight: .heavy)
        
        let labNotes = factoryLabels.labelParametrs2(addView: mainView, text1: "Залог:".loc())
        labNotes.topAnchor.constraint(equalTo: labTypeObject.bottomAnchor, constant: 58).isActive = true
        labNotes.font = .systemFont(ofSize: 18, weight: .heavy)
        
        let arenda = factoryLabels.labelParametrs2(addView: mainView, text1: "Аренда:".loc())
        arenda.topAnchor.constraint(equalTo: labNotes.bottomAnchor, constant: 18).isActive = true
        arenda.font = .systemFont(ofSize: 18, weight: .heavy)
        
        let labPhoto = factoryLabels.labelParametrs2(addView: mainView, text1: "Животные:".loc())
        labPhoto.topAnchor.constraint(equalTo: arenda.bottomAnchor, constant: 20).isActive = true
        labPhoto.font = .systemFont(ofSize: 18, weight: .heavy)
        
        let numberContractL = factoryLabels.labelParametrs2(addView: mainView, text1: "№ договора:".loc())
        numberContractL.topAnchor.constraint(equalTo: labPhoto.bottomAnchor, constant: 23).isActive = true
        numberContractL.font = .systemFont(ofSize: 18, weight: .heavy)
        
        let contractNumber = factoryLabels.labelParametrs2(addView: mainView, text1: "Договор с:".loc())
        contractNumber.topAnchor.constraint(equalTo: numberContractL.bottomAnchor, constant: 23).isActive = true
        contractNumber.font = .systemFont(ofSize: 18, weight: .heavy)
        
        let contractNumber2 = factoryLabels.labelParametrs2(addView: mainView, text1: "                  по:".loc())
        contractNumber2.topAnchor.constraint(equalTo: contractNumber.bottomAnchor, constant: 23).isActive = true
        contractNumber2.font = .systemFont(ofSize: 18, weight: .heavy)
              
        let payment = factoryLabels.labelParametrs2(addView: mainView, text1: "") //"Оплатa:".loc()
        payment.topAnchor.constraint(equalTo: contractNumber2.bottomAnchor, constant: 18).isActive = true
        payment.font = .systemFont(ofSize: 18, weight: .heavy)
        payment.isHighlighted = true
        
        let notes = factoryLabels.labelParametrs2(addView: mainView, text1: "Заметка:".loc())
        notes.topAnchor.constraint(equalTo: contractNumber2.bottomAnchor, constant: 65).isActive = true
        
        //MARK:  текст филд поля
        object = factoryTextView.make(addView: mainView, text: tenantData?.numbObjectTen ?? "Выберете объект".loc(), height: 35, labelY: labNumberObject, label2: payment, lines: 1)
        object.backgroundColor = .yesPaymentCollor.withAlphaComponent(0.2)
        
        surname = factoryTextView.make(addView: mainView, text: tenantData?.surnameTen ?? "".loc(), height: 35, labelY: labAdress, label2: payment, lines: 1)
        
        name = factoryTextView.make(addView: mainView, text: tenantData?.nameTen ?? "".loc(), height: 35, labelY: labFloor, label2: payment, lines: 1)
        
        patronymic = factoryTextView.make(addView: mainView, text: tenantData?.patronymicTen ?? "".loc(), height: 35, labelY: labNumberFlat, label2: payment, lines: 1)
        
        numberPhone = factoryTextView.make(addView: mainView, text: tenantData?.telephone1Ten ?? "".loc(), height: 35, labelY: labTypeObject, label2: payment, lines: 1)
        
        numberPhone2 = factoryTextView.make2(addView: mainView, text: tenantData?.telNameNumber2 ?? "", height: 35, lines: 1)
        numberPhone2.topAnchor.constraint(equalTo: numberPhone.bottomAnchor, constant: 5).isActive = true
        numberPhone2.leadingAnchor.constraint(equalTo: mainView.leadingAnchor, constant: 5).isActive = true
        numberPhone2.widthAnchor.constraint(equalToConstant: 110).isActive = true
        
        numberPhone3 = factoryTextView.make2(addView: mainView, text: tenantData?.telNumb2 ?? "Тел.".loc(), height: 35, lines: 1)
        numberPhone3.leadingAnchor.constraint(equalTo: numberPhone2.trailingAnchor, constant: 15).isActive = true
        numberPhone3.topAnchor.constraint(equalTo: numberPhone.bottomAnchor, constant: 5).isActive = true
        numberPhone3.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -5).isActive = true
        
        deposit = factoryTextView.make(addView: mainView, text: tenantData?.depositTen ?? "", height: 35, labelY: labNotes, label2: payment, lines: 1)
        
        rent = factoryTextView.make(addView: mainView, text: tenantData?.rentSumm ?? "", height: 35, labelY: arenda, label2: payment, lines: 1)
        rent.delegate = self
        
        animals =  factoryLabels.make22(addView: mainView, text: tenantData?.animalTen ?? "нет животных".loc(), height: 35)
        animals.centerYAnchor.constraint(equalTo: labPhoto.centerYAnchor).isActive = true
        animals.leadingAnchor.constraint(equalTo: deposit.leadingAnchor, constant: 0).isActive = true
        animals.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -5).isActive = true
        animals.textAlignment = .center
        animals.isUserInteractionEnabled = true
        animals.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(animalsTap)))
        
        changeCollorTextOfTap.changeCollorTextOfTap2(textView: animals, text1: "есть животные".loc(), collor1: .systemOrange.withAlphaComponent(0.3), text2: "нет животных".loc() , collor2: .systemBlue.withAlphaComponent(0.3))

        numberContract = factoryTextView.make(addView: mainView, text: tenantData?.contractNuber ?? "-", height: 35, labelY: numberContractL, label2: payment, lines: 1)
        
        // с
        dataContract = factoryTextView.make2(addView: mainView, text: tenantData?.date1Contract ?? "д.м.г".loc(), height: 35, lines: 1)
        dataContract.topAnchor.constraint(equalTo: numberContract.bottomAnchor, constant: 7).isActive = true
        dataContract.leadingAnchor.constraint(equalTo: animals.leadingAnchor, constant: 0).isActive = true
        dataContract.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -5).isActive = true
        dataContract.delegate = self
        dataContract.keyboardType = .numberPad
        // по
        dataContract2 = factoryTextView.make2(addView: mainView, text: tenantData?.date2Contract ?? "д.м.г".loc(), height: 35, lines: 1)
        dataContract2.topAnchor.constraint(equalTo: dataContract.bottomAnchor, constant: 7).isActive = true
        dataContract2.leadingAnchor.constraint(equalTo: animals.leadingAnchor, constant: 0).isActive = true
        dataContract2.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -5).isActive = true
        dataContract2.delegate = self
        dataContract2.keyboardType = .numberPad
///_______________________________________________________________________________________________________________
        /// ЗАПРЕЩАЮ ПЕРЕСОЗДАВАТЬ ДАТУ ДОГОВОРА
        tenantData?.date1Contract != nil ? (dataContract.isUserInteractionEnabled = false) : ()
        tenantData?.date2Contract != nil ? (dataContract2.isUserInteractionEnabled = false) : ()
        
//        let dateFormatter = DateFormatter()
//        dateFormatter.dateFormat = "dd.MM.yy"
//        let startDate1 = dateFormatter.date(from: tenantData?.date1Contract ?? "д.м.г" )
//        let endDate1 = dateFormatter.date(from: tenantData?.date2Contract ?? "д.м.г" )
//        
//        if startDate1 != nil || endDate1 != nil {
//            self.dataContract.backgroundColor = .yesPaymentCollor.withAlphaComponent(0.6)
//            self.dataContract2.backgroundColor = .yesPaymentCollor.withAlphaComponent(0.6)
//        } else {
//            if tenantData?.date1Contract != nil || tenantData?.date2Contract != nil {
//                
//            }
//            tenantData?.date2Contract == nil ? (showAlert(title: "Внимание, внимательно ставьте дату договора".loc(), message: "Пересоздать дату договора после сохранения невозможно".loc(), viewController: self)) : ()
//            self.dataContract.backgroundColor = .redControlField.withAlphaComponent(0.6)
//            self.dataContract2.backgroundColor = .redControlField.withAlphaComponent(0.6)
//        }
        setCollorTextFielDateContract(on_of_notification: true, string1: tenantData?.date1Contract ?? "д.м.г", string2: tenantData?.date2Contract ?? "д.м.г")
        
        if tenantData?.date2Contract == "д.м.г" || tenantData?.date2Contract == "д.м.г" {
            DispatchQueue.main.async {
                self.dataContract.backgroundColor = .redControlField.withAlphaComponent(0.6)
                self.dataContract2.backgroundColor = .redControlField.withAlphaComponent(0.6)
                self.showAlert(title: "Внимание, некорректная дата договора".loc(), message: "Создайте нового арендатора и укажите дату в правильном формате".loc(), viewController: self)
            }
        }
        
        

       /* tenantData?.date2Contract == nil ? (showAlert(title: "Внимание, внимательно ставьте дату договора".loc(), message: "Пересоздать дату договора после сохранения невозможно".loc(), viewController: self)) : ()*/   /// уведомление
///_______________________________________________________________________________________________________________
        
//        rent = factoryTextView.make(addView: mainView, text: tenantData?.rentSumm ?? "0", height: 35, labelY: arenda, label2: payment, lines: 1)
//        rent.delegate = self
        
        dataPyment = factoryTextView.make(addView: mainView, text: tenantData?.paymentDateRent ?? "нужно поле удалить это", height: 35, labelY: payment, label2: notes, lines: 1)
        dataPyment.delegate = self
        dataPyment.isHidden = true /////00=
        
        note = factoryTextView.make(addView: mainView, text: tenantData?.noteTenant ?? "", height: 130, labelY: notes, label2: labTypeObject, lines: 5)
        note.delegate = self
        
        //MARK: пикер вью objects names
        myPickerView.translatesAutoresizingMaskIntoConstraints = false
        
        myPickerView.delegate = self
        myPickerView.dataSource = self
        
        let namesAllObjectsArray = modelData.allNamesNumberObjects()
        
        soursePicker = namesAllObjectsArray //["Обьект 1", "Обьект 2", "Обьект 3", "Обьект 4"] // из кор дата имена обьектов
        
        object.inputView = myPickerView
        myPickerView.sizeToFit()
        
        toolbar.sizeToFit()
        
        let doneButton = UIBarButtonItem(title: "Сохранить".loc(), style: .plain, target: self, action: #selector(dismissPicker))
        let flexibleSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)

        toolbar.setItems([flexibleSpace, doneButton, flexibleSpace], animated: false)
        
        object.inputAccessoryView = toolbar
        
    }
    
    //MARK: меняю значение с животным
    @objc func animalsTap() {
        // Запуск вибрации
        let generator = UIImpactFeedbackGenerator(style: .rigid)
        generator.impactOccurred()
        DispatchQueue.main.async{
            self.changeCollorTextOfTap.changeCollorTextOfTap(textView: self.animals, text1: "есть животные".loc(), collor1: .systemOrange.withAlphaComponent(0.3), text2: "нет животных".loc() , collor2: .systemBlue.withAlphaComponent(0.3))
            
            
            self.changeCollorTextOfTap.changeCollorTextOfTap2(textView: self.animals, text1: "есть животные".loc(), collor1: .systemOrange.withAlphaComponent(0.3), text2: "нет животных".loc() , collor2: .systemBlue.withAlphaComponent(0.3))
        }
        
    }
    
    //MARK: обработка пикера
    @objc func dismissPicker() {
            // Убедитесь, что выбранный индекс установлен на 0, если ничего не было выбрано
            let selectedRow = myPickerView.selectedRow(inComponent: 0)
            if selectedRow == -1 {
                myPickerView.selectRow(0, inComponent: 0, animated: false) // Установите первый элемент как выбранный
            }
            
            // Получите значение из выбранного элемента
            let selectedValue = soursePicker[myPickerView.selectedRow(inComponent: 0)]
            object.text = selectedValue // Установите текст в текстовое поле или другой элемент
            object.resignFirstResponder() // Закрыть пикер
    }
    
    //MARK: КНОПКА СОХРАНИТЬ
    @objc func tapBut() {
        // действие - сохранить ячейку в коре дата
        self.saveAllDataTenant()
        
//        if tenantData?.date2Contract == "д.м.г" || tenantData?.date2Contract == "д.м.г" {
//            self.tenantData?.updateTenantInfoArray(upcontrolInfoArray: self.arrayInfoControl)
//        }
        
        self.navigationController?.popViewController(animated:  true) // выход на предыдущ экран
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    
    func setCollorTextFielDateContract(on_of_notification: Bool, string1: String, string2: String) {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd.MM.yy"
        let startDate1 = dateFormatter.date(from: string1 ) // tenantData?.date1Contract ?? "д.м.г"
        let endDate1 = dateFormatter.date(from: string2 ) // tenantData?.date2Contract ?? "д.м.г"
        
        if startDate1 != nil   {
            self.dataContract.backgroundColor = .yesPaymentCollor.withAlphaComponent(0.6)
           
        } else {
            if tenantData?.date1Contract != nil  {
            }
            if on_of_notification == true {
                tenantData?.date2Contract == nil ? (showAlert(title: "Внимание, внимательно ставьте дату договора".loc(), message: "Пересоздать дату договора после сохранения невозможно".loc(), viewController: self)) : ()
            }
            self.dataContract.backgroundColor = .redControlField.withAlphaComponent(0.6)
        }
        
        if   endDate1 != nil {
            self.dataContract2.backgroundColor = .yesPaymentCollor.withAlphaComponent(0.6)
        } else {
            if  tenantData?.date2Contract != nil {
            }
            if on_of_notification == true {
                tenantData?.date2Contract == nil ? (showAlert(title: "Внимание, внимательно ставьте дату договора".loc(), message: "Пересоздать дату договора после сохранения невозможно".loc(), viewController: self)) : ()
            }
            self.dataContract2.backgroundColor = .redControlField.withAlphaComponent(0.6)
        }
        
    }
}





extension NewTenantViewController {
    
    // MARK: -=- PICKER
    func numberOfComponents(in pickerView: UIPickerView) -> Int {  /// КОЛ-ВО   РЯДОВ   UIPickerView
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        
        return  self.soursePicker.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return self.soursePicker[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        selectedValue = soursePicker[row]
    }
    
    // MARK: -  жест нажатие для скрытия клавиатуры (при нажатии на любое место экрана)
    func hideKeyBoard() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }
    
    @objc func hideKeyboard() {
        UIView.animate(withDuration: 0.6 ) {
            //            self.saveAllDataTenant()
            DispatchQueue.main.async {
                self.setCollorTextFielDateContract(on_of_notification: false, string1: self.dataContract.text, string2: self.dataContract2.text)
                self.view.endEditing(true)
            }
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
            
//            
//            if tenantData?.date2Contract != "д.м.г" || tenantData?.date2Contract == "д.м.г" {
//                print("== д.м.г = попытка перезаписать")
//                self.manager.addNewTenant(newcontrolInfoArray: self.arrayInfoControl)
//            }
//            
            self.saveAllDataTenant()
            self.navigationController?.popViewController(animated:  true) // выход на предыдущ экран
        }
    }
    
    //MARK: получает от делегата uitexview активное текст поле
    func textViewDidBeginEditing(_ textView: UITextView) {
        activeTextField = textView
    }
    
    
    func textViewDidEndEditing(_ textView: UITextView) {
        activeTextField = nil
    }
    
    
    // MARK: -  наблюдатель за клавиатурой
    func upTextForKeyboard(){
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        
        NotificationCenter.default.addObserver(self, selector:  #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    
    // MARK: - при появлении клавиатуры
    @objc func keyboardWillShow(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let keyboardSize = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue else { return }
        
        let keyboardFrame = keyboardSize.cgRectValue
        let keyboardHeight = keyboardFrame.height
        
        if let activeTextField = self.activeTextField {
            let bottomOfTextField = activeTextField.frame.origin.y + activeTextField.frame.size.height
            let scrollY = bottomOfTextField - (self.scrollAll.frame.size.height - keyboardHeight)
            
            if scrollY > 0 {
                let contentOffset = CGPoint(x: 0, y: scrollY + 10)
                self.scrollAll.setContentOffset(contentOffset, animated: true)
            }
        }
    }
    
    
    //MARK: - при уборке клавиатуры
    @objc func keyboardWillHide(_ notification: Notification) {
        //        self.saveAllDataTenant()
        self.scrollAll.setContentOffset(.zero, animated: true)
        
    }
    
    func textViewDidChange(_ textView: UITextView) {
        // Проверяем, является ли это текстовое поле полем для даты
        if textView == dataContract || textView == dataContract2 {
            // Получаем текущее значение текста
            let currentText = textView.text ?? ""
            // Удаляем все символы, кроме цифр
            let digits = currentText.replacingOccurrences(of: "[^0-9]", with: "", options: .regularExpression)
            
            // Проверяем длину и добавляем маску
            var formattedString = ""
            for (index, character) in digits.enumerated() {
                if index == 2 || index == 4 {
                    formattedString.append(".")
                }
                if index == 6 {
                    formattedString.append("г.".loc())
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
    
    /// НАСТРОЙКА ФУНК ДЛЯ АЛЕРТОВ
    func showAlert(title: String, message: String, viewController: UIViewController) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        
        // Добавление кнопки "OK"
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        
        // Отображение алерта
        viewController.present(alert, animated: true, completion: nil)
    }
}
