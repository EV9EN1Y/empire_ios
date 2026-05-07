//
//  controlPayment.swift
//  Empire
//
//  Created by Евгений Черников on 04.02.2025.
//

import Foundation
import UIKit

class СontrolPayment: BaseViewController, UITableViewDelegate, UITableViewDataSource, UITextViewDelegate, UpInterfaceControlVC {

    private let manager = ManagerCoreData.shared
    var tenantData: DataTenants?
    private let modelData = ModelData()
    
    let controlCell = ControlCell()
    
    var indexOne: IndexPath!
    
    private let factoryLabels = FactoryLabels()
    private let tablePayment = UITableView()
    private let factoryUiview = FactoryUiview()
    private let changeCollorTextOfTap = ChangeCollorTextOfTap()
    
    var object = UITextView()
    var adres = UITextView()
    var contractData01 = UITextView()
    var contractData2 = UITextView()
    var tenant = UITextView()
    var number1 = UITextView()
    var number2 = UITextView()
    var animals = UILabel()
    var summArend = UITextView()
    var communalPay = UITextView()
    
    private var btnBack = UIButton()
    
    var note = UITextView()
    
    var mainView = UIView()
    
    var nsConstrTop = NSLayoutConstraint()
    var nsConstrBot = NSLayoutConstraint()
    
    //var cellData: [[String]] = []
    
    private let factoryButton = FactoryButton()
    private let factoryTextView = FactoryTextView()
    
    
    var activeTextField: UITextView?
    
    override func viewWillAppear(_ animated: Bool) {  // обновление данных перед появлением экрана
        manager.fetchAllTennants()
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        allObjects()
    }
    
    
    private func allObjects() {
        allObject()
        hideKeyBoard()
        swipeRight()
     //   upTextForKeyboard()
    }
    
    //действие кнопка назад
    @objc func backVCTop() {
        // Запуск вибрации
        let generator = UIImpactFeedbackGenerator(style: .rigid)
        generator.impactOccurred()
        // save data
        tenantData?.updateTenant3(upnoteControl: note.text)
        self.navigationController?.popViewController(animated: true)
    }
    
    private func allObject() {
        
        //кнопка назад
        btnBack =  factoryButton.buttonBack(addView: view, text: "назад".loc())
        btnBack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0).isActive = true
        btnBack.topAnchor.constraint(equalTo: view.topAnchor, constant: 57).isActive = true
        btnBack.addTarget(self, action: #selector(backVCTop), for: .touchUpInside)
        
        //MARK:  лейбл
        let topLab = factoryLabels.labelTop2(addView: view )
        topLab.text = "К О Н Т Р О Л Ь   О П Л А Т Ы".loc()
        topLab.textColor = .darkGrenCollor
        topLab.leadingAnchor.constraint(equalTo: btnBack.trailingAnchor, constant: 1).isActive = true
        topLab.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -1).isActive = true
        

        //MARK: sett table
        view.addSubview(tablePayment)
        tablePayment.translatesAutoresizingMaskIntoConstraints = false
        tablePayment.dataSource = self
        tablePayment.delegate = self
        tablePayment.register(ControlCell.self, forCellReuseIdentifier: "ControlCell")
        tablePayment.backgroundColor = .white//.calendBackCollor
        nsConstrTop = tablePayment.topAnchor.constraint(equalTo: view.topAnchor, constant: 420)
        nsConstrTop.isActive = true
        nsConstrBot = tablePayment.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -20)
        nsConstrBot.isActive = true
        tablePayment.leadingAnchor.constraint(equalTo: view.leadingAnchor).isActive = true
        tablePayment.trailingAnchor.constraint(equalTo: view.trailingAnchor).isActive = true
        
        //MARK: зеленое вью
        mainView = factoryUiview.createBackView3(addView: view)
        mainView.topAnchor.constraint(equalTo: view.topAnchor, constant: 92).isActive = true
        mainView.heightAnchor.constraint(equalToConstant: 320).isActive = true
      
        

        //      MARK: - лейблы
        let object1 = factoryLabels.labelParametrsControl(addView: mainView, text1: "Объект №".loc(), wight: 280)
        object1.topAnchor.constraint(equalTo: mainView.topAnchor, constant: 12.5).isActive = true
        
        
        let adres1 = factoryLabels.labelParametrsControl(addView: mainView, text1: "Адресс:".loc(), wight: 280)
        adres1.topAnchor.constraint(equalTo: object1.bottomAnchor, constant: 12.5).isActive = true
        
        let contractData1 = factoryLabels.labelParametrsControl(addView: mainView, text1: "Договор    с                           по:".loc(), wight: 360)
        contractData1.topAnchor.constraint(equalTo: adres1.bottomAnchor, constant: 12.5).isActive = true
        
        let tenant1 = factoryLabels.labelParametrsControl(addView: mainView, text1: "Арендатор:".loc(), wight: 280)
        tenant1.topAnchor.constraint(equalTo: contractData1.bottomAnchor, constant: 12.5).isActive = true
        
        let number11 = factoryLabels.labelParametrsControl(addView: mainView, text1: "тел.1:".loc(), wight: 280)
        number11.topAnchor.constraint(equalTo: tenant1.bottomAnchor, constant: 12.5).isActive = true
        
        let number12 = factoryLabels.labelParametrsControl(addView: mainView, text1: "тел.2:".loc(), wight: 280)
        number12.topAnchor.constraint(equalTo: number11.bottomAnchor, constant: 12.5).isActive = true
        
        let animals1 = factoryLabels.labelParametrsControl(addView: mainView, text1: "Животные:".loc(), wight: 280)
        animals1.topAnchor.constraint(equalTo: number12.bottomAnchor, constant: 12.5).isActive = true
                
//        let summArend1 = factoryLabels.labelParametrsControl(addView: mainView, text1: "Aрендa:", wight: 280)
//        summArend1.topAnchor.constraint(equalTo: animals1.bottomAnchor, constant: 15).isActive = true
//        
//        let communalPay1 = factoryLabels.labelParametrsControl(addView: mainView, text1: "ЖКХ:", wight: 280)
//        communalPay1.topAnchor.constraint(equalTo: summArend1.bottomAnchor, constant: 15).isActive = true
        
        
        
        //MARK: - лейблы с полями
        object = factoryTextView.make(addView: mainView, text: tenantData?.numbObjectTen ?? "нет имени".loc(), height: 30, labelY: object1, label2: tenant1, lines: 1)
        object.isUserInteractionEnabled = false
        object.backgroundColor = .darkGrenCollor.withAlphaComponent(0.2)
        
        adres = factoryTextView.make(addView: mainView, text: modelData.addressObject(nameObject: object.text) ?? "#", height: 30, labelY: adres1, label2: tenant1, lines: 2)
        adres.backgroundColor = .darkGrenCollor.withAlphaComponent(0.2)
        adres.isUserInteractionEnabled = false
        
        contractData01 = factoryTextView.make2(addView: mainView, text: tenantData?.date1Contract ?? "", height: 30, lines: 1)
        contractData01.topAnchor.constraint(equalTo: adres.bottomAnchor, constant: 5).isActive = true
        contractData01.leadingAnchor.constraint(equalTo: tenant1.trailingAnchor, constant: -155).isActive = true
        contractData01.widthAnchor.constraint(equalToConstant: 85).isActive = true
        contractData01.isUserInteractionEnabled = false
        contractData01.backgroundColor = .darkGrenCollor.withAlphaComponent(0.2)
        
        contractData2 = factoryTextView.make2(addView: mainView, text: tenantData?.date2Contract ?? "", height: 30, lines: 1)
        contractData2.leadingAnchor.constraint(equalTo: contractData01.trailingAnchor, constant: 45).isActive = true
        contractData2.topAnchor.constraint(equalTo: adres.bottomAnchor, constant: 5).isActive = true
        contractData2.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -5).isActive = true
        contractData2.isUserInteractionEnabled = false
        contractData2.backgroundColor = .darkGrenCollor.withAlphaComponent(0.2)
        
        let name0 = (tenantData?.nameTen ?? "")
        let name1 = (tenantData?.surnameTen ?? "" )
        let name2 = (tenantData?.patronymicTen ?? "" )
        
        tenant = factoryTextView.make(addView: mainView, text: name0 + " " + name1 + " " + name2, height: 30, labelY: tenant1, label2: tenant1, lines: 1)
        tenant.isUserInteractionEnabled = false
        tenant.backgroundColor = .darkGrenCollor.withAlphaComponent(0.2)
        
        number1 = factoryTextView.make(addView: mainView, text: tenantData?.telephone1Ten ?? "", height: 30, labelY: number11, label2: tenant1, lines: 1)
        number1.isUserInteractionEnabled = false
        number1.backgroundColor = .darkGrenCollor.withAlphaComponent(0.2)
        
        number2 = factoryTextView.make(addView: mainView, text: tenantData?.telNumb2 ?? "", height: 30, labelY: number12, label2: tenant1, lines: 1)
        number2.isUserInteractionEnabled = false
        number2.backgroundColor = .darkGrenCollor.withAlphaComponent(0.2)
        
        animals =  factoryLabels.make22(addView: mainView, text: tenantData?.animalTen ?? "", height: 30)
        animals.centerYAnchor.constraint(equalTo: animals1.centerYAnchor).isActive = true
        animals.leadingAnchor.constraint(equalTo: tenant.leadingAnchor, constant: 0).isActive = true
        animals.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -5).isActive = true
        animals.textAlignment = .center
        animals.isUserInteractionEnabled = true
   //     animals.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(animalsTap)))
        
        self.changeCollorTextOfTap.changeCollorTextOfTap2(textView: self.animals, text1: "есть животные".loc(), collor1: .systemOrange.withAlphaComponent(0.3), text2: "нет животных".loc() , collor2: .systemBlue.withAlphaComponent(0.3))
        animals.isUserInteractionEnabled = false
        
        //заметка котроля
        note = factoryTextView.make2(addView: mainView, text: tenantData?.noteControl ?? "Заметка".loc(), height: 60, lines: 7)
        note.topAnchor.constraint(equalTo: animals.bottomAnchor, constant: 5).isActive = true
        note.leadingAnchor.constraint(equalTo: mainView.leadingAnchor, constant: 8).isActive = true
        note.trailingAnchor.constraint(equalTo: mainView.trailingAnchor, constant: -5).isActive = true
 
    }
    

    
    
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
            tenantData?.updateTenant3(upnoteControl: note.text)
                       
            self.navigationController?.popViewController(animated:  true) // выход на предыдущ экран
        }
    }
    
    //MARK: - =  delegat func_s  = -
    func upControlVC() {
        
        UIView.animate(withDuration: 0.5) {
           
            self.mainView.alpha = 0
           
            self.nsConstrTop.isActive = false
            self.nsConstrTop = self.tablePayment.topAnchor.constraint(equalTo: self.view.topAnchor, constant: 100)
            self.nsConstrTop.isActive = true
            
            self.nsConstrBot.isActive = false
            self.nsConstrBot = self.tablePayment.bottomAnchor.constraint(equalTo: self.view.bottomAnchor, constant: -360)
            self.nsConstrBot.isActive = true

            self.view.layoutIfNeeded()
            
        } completion: { _ in
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                self.mainView.isHidden = true
            }
        }
    }
    
    func downControlVC() {
        UIView.animate(withDuration: 0.5) {
 
                self.mainView.isHidden = false
                
                self.nsConstrTop.isActive = false
                self.nsConstrTop = self.tablePayment.topAnchor.constraint(equalTo: self.view.topAnchor, constant: 420)
                self.nsConstrTop.isActive = true
                
                self.nsConstrBot.isActive = false
                self.nsConstrBot = self.tablePayment.bottomAnchor.constraint(equalTo: self.view.bottomAnchor, constant: -20)
                self.nsConstrBot.isActive = true
                
                self.view.layoutIfNeeded()
            
        } completion: { _ in
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                UIView.animate(withDuration: 0.3) {
                    self.mainView.alpha = 1
                }
                self.mainView.isHidden = false
            }
        }
    }
}



// MARK:  - e x t e n s i o n -
extension СontrolPayment {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        tenantData?.controlInfoArray?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = self.tablePayment.dequeueReusableCell(withIdentifier: "ControlCell", for: indexPath) as! ControlCell
        
        cell.index = indexPath
        
        cell.indexFinal = indexOne
        
        
        cell.topLab.text           = tenantData?.controlInfoArray?[indexPath.row][0]   // месяц
        cell.dataRentDataBut.text  = tenantData?.controlInfoArray?[indexPath.row][1]   // не оплачено аренда
        cell.dataCommunBut.text    = tenantData?.controlInfoArray?[indexPath.row][2]   // не оплачено жкх
        cell.countControl.text     = tenantData?.controlInfoArray?[indexPath.row][3]   // не получено счетч
        cell.rentSumma.text        = tenantData?.controlInfoArray?[indexPath.row][4]   // сумма аренды
        cell.dataRentData.text     = tenantData?.controlInfoArray?[indexPath.row][5]   // дата аренды
        cell.comunSumma.text       = tenantData?.controlInfoArray?[indexPath.row][6]   // сумма конмуналки
        cell.dataCommunValue.text  = tenantData?.controlInfoArray?[indexPath.row][7]   // дата комуналки
        
            cell.coldOneValue.text     = tenantData?.controlInfoArray?[indexPath.row][8]   // холод 1 перв знач
            cell.coldOneVolume.text    = tenantData?.controlInfoArray?[indexPath.row][9]   // холо 1 объем
            
            cell.heatOneValue.text     = tenantData?.controlInfoArray?[indexPath.row][10]  // гор 1 перв знач
            cell.heatOneVolume.text    = tenantData?.controlInfoArray?[indexPath.row][11]  // гор 1 объем
            
            cell.coldTwoValue.text     = tenantData?.controlInfoArray?[indexPath.row][12]  // хол 2 знач
            cell.coldTwoVolume.text    = tenantData?.controlInfoArray?[indexPath.row][13]  // хол 2 объем
            
            cell.heatTwoValue.text     = tenantData?.controlInfoArray?[indexPath.row][14]  // гор 2 знач
            cell.heatTwoVolume.text    = tenantData?.controlInfoArray?[indexPath.row][15]  // гор 2 обьем

  
        /// ВСЕ НАСТРОЕНО КРОМЕ ФУНКЦИИ ОБНОВЛЕНИЯ ДАННЫХ ЭТОГО МАССИВА
        cell.delegate = self
        
        
  
        return cell
    }
    
   
       

    
}

