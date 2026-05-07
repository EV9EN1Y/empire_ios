//
//  ActionViewController.swift
//  Empire
//
//  Created by Евгений Черников on 12.01.2025.
//

import UIKit
import UserNotifications

class ActionViewController: BaseViewController, UITableViewDelegate, UITableViewDataSource, UITextViewDelegate {
    
    private let manager = ManagerCoreData.shared // менеджер имеет доступ ко  всем данныем
    var tenantData: DataTenants?
    
    private let modelData = ModelData()
    
    private let notifications = Notifications()
    
    let baseViewController = BaseViewController()
    let factoryLabels = FactoryLabels()
    private let factoryButton = FactoryButton()
    
    private let tableViewAction = UITableView()
    var hasNotified2 = false
    
    override func viewWillAppear(_ animated: Bool) {  // обновление данных перед появлением экрана
        manager.fetchAllTennants()
        tableViewAction.reloadData()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        setupAllObject()
        upTextForKeyboard()
        
        baseViewController.tapCalendarClouser = { [weak self] in self?.navigateToCalendar() }
        baseViewController.tapObjectClouser   = { [weak self] in self?.navigateToObject()   }
        baseViewController.tapPersonClouser   = { [weak self] in self?.navigateToPerson()   }
        baseViewController.tapActionClouser   = { [weak self] in self?.navigateToAction()   }
        
        deleteLastNotification()
        requestNotificationPermission()
    }
    
    
    
    // нажатие на календарь
    private func navigateToCalendar() {
        let nextVC = CalendarViewController()
        navigationController?.pushViewController(nextVC, animated: true)
    }
    
    // нажатие на объекты
    private func navigateToObject() {
        let nextVC = AllObjectViewController()
        navigationController?.pushViewController(nextVC, animated: true)
    }
    
    // нажатие на арендаторы
    private func navigateToPerson() {
        let nextVC = AllTenantViewController()
        navigationController?.pushViewController(nextVC, animated: true)
    }
    
    // нажатие на события
    private func navigateToAction() {
        let nextVC = ActionViewController()
        navigationController?.pushViewController(nextVC, animated: true)
    }
    
    
    func deleteLastNotification() { //удаляю все старые уведомления
        let center = UNUserNotificationCenter.current()
        center.removeAllPendingNotificationRequests()
    }
    
    /// ЗАПРОС УВЕДОМЛЕНИЙ
    func requestNotificationPermission() {
        let center = UNUserNotificationCenter.current()
        center.requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if let error = error {
                print("Ошибка разрешения: \(error.localizedDescription)")
            } else if granted {
                print("Разрешение на уведомления получено.")
                self.notifications.qq() // Вызов уведомления только если разрешение получено
            } else {
                print("Разрешение на уведомления не получено.")
            }
        }
    }
    
    
    
    
    private func setupAllObject(){
        let _ =  baseViewController.makeFooter(addView: view)
        
        let topLab = factoryLabels.labelTop(addView: view)
        topLab.text = "Б Л И Ж А Й Ш И Е  С О Б Ы Т И Я".loc()
        
        
        //setting table view
        view.addSubview(tableViewAction)
        tableViewAction.translatesAutoresizingMaskIntoConstraints = false
        tableViewAction.backgroundColor = .white
        tableViewAction.dataSource = self
        tableViewAction.delegate = self
        tableViewAction.register(ActionCellVC.self, forCellReuseIdentifier: "ActionCellVC") // ячейка
        tableViewAction.separatorStyle = .none
        
        
        tableViewAction.topAnchor.constraint(equalTo: view.topAnchor, constant: 110).isActive = true
        tableViewAction.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 5).isActive = true
        tableViewAction.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -5).isActive = true
        tableViewAction.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -130).isActive = true
        
        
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
    
    
    func upTextForKeyboard(){
        //MARK: увед появление клавиатуры
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        //MARK: увед уборка клавиатуры
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    //MARK: поднятие ленты после открытия клавиатуры
    @objc func keyboardWillShow(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let keyboardSize = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue else { return }
        
        let keyboardFrame = keyboardSize.cgRectValue
        let keyboardHeight = keyboardFrame.height
        
        UIView.animate(withDuration: 0.4) {
            
            let contentInsets = UIEdgeInsets(top: 0, left: 0, bottom: keyboardHeight - 200, right: 0)
            self.tableViewAction.contentInset = contentInsets
            self.tableViewAction.scrollIndicatorInsets = contentInsets
            
            if let selectedIndexPath = self.tableViewAction.indexPathForSelectedRow {
                
                self.tableViewAction.scrollToRow(at: selectedIndexPath, at: .middle, animated: true)
            } else {
                
                let lastRowIndex = self.tableViewAction.numberOfRows(inSection: 0) - 1
                if lastRowIndex >= 0 {
                    let lastIndexPath = IndexPath(row: lastRowIndex, section: 0)
                    self.tableViewAction.scrollToRow(at: lastIndexPath, at: .bottom, animated: true)
                }
            }
            
            
        }
    }
    
    //MARK: скрытиe клавиатуры       возврат ленты после скрытия клавиатуры
    @objc func keyboardWillHide(_ notification: Notification) {
        UIView.animate(withDuration: 0.4) {
            print("проверкa убрал клавиатуру ")
            
            let contentInsets = UIEdgeInsets.zero
            self.tableViewAction.contentInset = contentInsets
            self.tableViewAction.scrollIndicatorInsets = contentInsets
        }
        
    }
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
}

extension ActionViewController {
    //MARK: data sourse...
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        manager.dataTenantM.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableViewAction.dequeueReusableCell(withIdentifier: "ActionCellVC", for: indexPath) as! ActionCellVC
        
        cell.labelObject.text = "  " + (manager.dataTenantM[indexPath.row].numbObjectTen ?? "") + "  "
        cell.note.text =  manager.dataTenantM[indexPath.row].noteControl ?? "заметка".loc()
        
        var rentInfo =  modelData.controlActionInformation(array: manager.dataTenantM[indexPath.row].controlInfoArray ?? [[]], indexSumm: 4, indexDate: 5, indexPayment: 1)
        
        var communInfo =  modelData.controlActionInformation(array: manager.dataTenantM[indexPath.row].controlInfoArray ?? [[]], indexSumm: 6, indexDate: 7, indexPayment: 2)
        
        cell.summRent.text =  "\n" + rentInfo[1] + " р.".loc()
        cell.summComun.text = "\n" + communInfo[1]  + " р.".loc()
        
        var daystr = "  Через ".loc()
        var dayStr2 = " дн. ".loc()
        
        var daystr5 = "  Через ".loc()
        var dayStr25 = " дн. ".loc()
        
        //если текущий день = сегоднящний
        let calendar = Calendar.current
        let currentDate = Date()
        let day0 = calendar.component(.day, from: currentDate)
        
        
        
        
        // если прошлые даты
        let x0 = Int(rentInfo[2]) ?? 0
        if  x0 < 0  {
            daystr = "".loc()
            dayStr2 = ""
            rentInfo[2] = "  Просрочено".loc()
        }
        
        let x1 = Int(communInfo[2]) ?? 0
        if x1 < 0 {
            daystr5 = ""
            dayStr25 = ""
            communInfo[2] = "  Просрочено"
        }
        
        // если завтрашний день
        let x4 = Int(rentInfo[5]) ?? 0
        
        if  x4 == day0 + 1  {
            daystr = ""
            dayStr2 = ""
            rentInfo[2] = "  Завтра".loc()
        }
        
        let x5 = Int(communInfo[5]) ?? 0
        if x5  == day0 + 1 {
            daystr5 = ""
            dayStr25 = ""
            communInfo[2] = "  Завтра"
        }
        
        // если это сегодня
        let x2 = Int(rentInfo[5]) ?? 0
        if  x2 == day0  {
            daystr = ""
            dayStr2 = ""
            rentInfo[2] = "  Сегодня".loc()
        }
        
        let x3 = Int(communInfo[5]) ?? 0
        if x3  == day0 {
            daystr5 = ""
            dayStr25 = ""
            communInfo[2] = "  Сегодня"
        }
        
        // если пустые значения
        let x22 = rentInfo[0]
        if  x22 == ""  {
            daystr = ""
            dayStr2 = ""
            rentInfo[2] = " "
        }
        
        let x33 = communInfo[0]
        if x33  == "" {
            daystr5 = ""
            dayStr25 = ""
            communInfo[2] = " "
        }
        
        
        
        // если больше 1 дня до олаты - показать число дней
        let x7 = Int(rentInfo[5]) ?? 0
        if  x7 > day0 + 1 {
            daystr = "  через".loc()
            dayStr2 = " дн.".loc()
            rentInfo[2] = rentInfo[2]
        }
        
        let x8 = Int(communInfo[5]) ?? 0
        if x8  > day0 + 1 {
            daystr5 = "  через"
            dayStr25 = " дн."
            communInfo[2] = communInfo[2]
        }
        
        // если больше 2 дня до олаты - показать число дней
        let x9 = Int(rentInfo[5]) ?? 0
        if  x9 > day0 + 2 {
            daystr = "  через"
            dayStr2 = " дн."
            rentInfo[2] = rentInfo[2] + " "
        }
        
        let x11 = Int(communInfo[5]) ?? 0
        if x11  > day0 + 2 {
            daystr5 = "  через"
            dayStr25 = " дн."
            communInfo[2] = communInfo[2] + " "
        }
        
        ///ВЫВОД АРЕНДЫ
        cell.labelNotes.text = " Оплата Аренды ".loc() + rentInfo[0]   + daystr.loc() + " " + rentInfo[2] + dayStr2.loc()
        
        
        switch rentInfo[2] {
        case "  Просрочено":
            cell.labelNotes.backgroundColor = .systemBlue.withAlphaComponent(0.3)
        case "  Завтра":
            cell.labelNotes.backgroundColor = .yellowContolField
        case "  Сегодня":
            cell.labelNotes.backgroundColor = .redControlField
        case " ":
            cell.labelNotes.backgroundColor = .backCollor
            
            
        default:
            cell.labelNotes.backgroundColor = .yesPaymentCollor.withAlphaComponent(0.3)
        }
        
        ///ВЫВОД  ЖКУ
        cell.labelNotes2.text = " Оплата ЖКХ       ".loc() + communInfo[0]   + daystr5.loc() + " " + communInfo[2] + dayStr25.loc()
        
        switch communInfo[2] {
        case "  Просрочено":
            cell.labelNotes2.backgroundColor = .systemBlue.withAlphaComponent(0.3)
        case "  Завтра":
            cell.labelNotes2.backgroundColor = .yellowContolField
        case "  Сегодня":
            cell.labelNotes2.backgroundColor = .redControlField
        case " ":
            cell.labelNotes2.backgroundColor = .backCollor
            
        default:
            cell.labelNotes2.backgroundColor = .yesPaymentCollor.withAlphaComponent(0.3)
        }
        
        
        return cell
    }
    
    /// НОМЕРА ИНДЕКСОВ ПО МАССИВУ arrayFinalMonths
    //    arrayFinalMonths[i][0] = arrayNameMouth[i]  // месяц
    //    arrayFinalMonths[i][1] = "не оплачено"      // не оплачено аренда
    //    arrayFinalMonths[i][2] = "не оплачено"      // не оплачено жкх
    //    arrayFinalMonths[i][3] = "не получены"      // не получены - счетчики
    //
    //    arrayFinalMonths[i][4] = "0"                // сумма аренды
    //    arrayFinalMonths[i][5] = ""                 // дата аренда
    //
    //    arrayFinalMonths[i][6] = "0"                // сумма жкх
    //    arrayFinalMonths[i][7] = ""                 // дата жкх
    //
    //    arrayFinalMonths[i][8] = "0"                // холод 1 (перв поле)
    //    arrayFinalMonths[i][9] = "0"                // хол 1 объем
    //    arrayFinalMonths[i][10] = "0"               // гор 1
    //    arrayFinalMonths[i][11] = "0"               // гор 1 объем
    //    arrayFinalMonths[i][12] = "0"               // хол 2
    //    arrayFinalMonths[i][13] = "0"               // хол 2 объем
    //    arrayFinalMonths[i][14] = "0"               // гор 2
    //    arrayFinalMonths[i][15] = "0"               // гор 2 объем
    
    
    //tap on cell
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let nextVC =  СontrolPayment()
        nextVC.tenantData = manager.dataTenantM[indexPath.row]
        nextVC.indexOne = [indexPath.row]   /// ПЕРЕДАЮ ИНДЕКС СУЩНОСТИ = ВЫБРАННОЙ ЯЧЕЙКИ
        navigationController?.pushViewController(nextVC, animated: true)
    }
    
}


