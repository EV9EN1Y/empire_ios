//
//  AllTenantViewController.swift
//  Empire
//
//  Created by Евгений Черников on 12.01.2025.
//

import UIKit
import UserNotifications

class AllTenantViewController: BaseViewController, UITableViewDataSource, UITableViewDelegate {
    
    private let manager = ManagerCoreData.shared // менеджер имеет доступ ко  всем данныем
    var tenantData: DataTenants?
    private var calendarViewController = CalendarViewController()
  //  let subscriptionManager = SubscriptionManager()
    
    let baseViewController = BaseViewController()
    let factoryLabels = FactoryLabels()
    private let modelData = ModelData()
    private let factoryButton = FactoryButton()
    
    private let tableViewAllTenant = UITableView()
    
    private var pay = "no"
    private var purchaseManager = PurchaseManager() //00
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateUI()
        view.backgroundColor = .white
        
      
        setupAllObject()
        
        baseViewController.tapCalendarClouser = { [weak self] in self?.navigateToCalendar() }
        baseViewController.tapObjectClouser   = { [weak self] in self?.navigateToObject()   }
        baseViewController.tapPersonClouser   = { [weak self] in self?.navigateToPerson()   }
        baseViewController.tapActionClouser   = { [weak self] in self?.navigateToAction()   }
        
        DispatchQueue.main.async {
  //          self.showCurrentSubscriptions()
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {  // обновление данных перед появлением экрана
        manager.fetchAllTennants()
        tableViewAllTenant.reloadData()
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
    
    
    /// запрос получение текущих подписок
    private func updateUI() {
        
        let info = UserDefaults.standard.string(forKey: "pay") ?? "0"
        
        if info == "yes" {
            print( "Cпасибо что остаетесь с нами (ten)")
            self.pay = "yes"
        }
        if info == "no" {
            print( "Нет действующих подписок (ten)")
            self.pay = "no"
        }
        if info == "0" {
            print( "!!!нет информации в user defaults - ten!!!")
            
        }
    }
    
    
    //MARK:  все содержимое
    private func setupAllObject(){
        
        let _ =  baseViewController.makeFooter(addView: view)
        
        let topLab = factoryLabels.labelTop2(addView: view)
        topLab.text = "В С Е  А Р Е Н Д А Т О Р Ы".loc()
        topLab.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10).isActive = true
        topLab.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10).isActive = true
        
        //setting table view
        view.addSubview(tableViewAllTenant)
        tableViewAllTenant.translatesAutoresizingMaskIntoConstraints = false
        tableViewAllTenant.backgroundColor = .white
        tableViewAllTenant.dataSource = self
        tableViewAllTenant.delegate = self
        tableViewAllTenant.register(NewTenantCellVC.self, forCellReuseIdentifier: "NewTenantCellVC") // ячейка
        tableViewAllTenant.separatorStyle = .none
        
        
        tableViewAllTenant.topAnchor.constraint(equalTo: view.topAnchor, constant: 110).isActive = true
        tableViewAllTenant.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 5).isActive = true
        tableViewAllTenant.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -5).isActive = true
        tableViewAllTenant.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -130).isActive = true
        
        //MARK: кнопка = Добавить арендатора
        let button1 = factoryButton.button(addSub: view, text: "Заселить арендатора".loc())
        button1.addTarget(self, action: #selector(tapBut), for: .touchUpInside)
    }
    
    //MARK:  нажатие кнопки переход на создание нового арендатора
    @objc func tapBut() {
        if  pay == "yes" {
            let vc = NewTenantViewController()
            // Запуск вибрации
            let generator = UIImpactFeedbackGenerator(style: .rigid)
            generator.impactOccurred()
            navigationController?.pushViewController(vc, animated: true)
        }
        
        if  pay == "no"  &&  manager.dataTenantM.count == 0 {
            let vc = NewTenantViewController()
            // Запуск вибрации
            let generator = UIImpactFeedbackGenerator(style: .rigid)
            generator.impactOccurred()
            navigationController?.pushViewController(vc, animated: true)
        }
        if  pay == "no"  &&  manager.dataTenantM.count >= 1 {
            // Создаем алерт для подтверждения удаления
            let alert = UIAlertController(title: "Требуется подписка", message: "Возможность добавлять неограниченное количество арендаторов и объектов доступна по подписке", preferredStyle: .alert)
            
            // Кнопка "Удалить"
            let deleteAction = UIAlertAction(title: "Показать", style: .cancel) { _ in
              
                let vc1 = CalendarViewController()
                self.navigationController?.pushViewController(vc1, animated: true)
                vc1.updateUI()
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    vc1.tapSubs()
                }
            }
            
            // Кнопка "Отменить"
            let cancelAction = UIAlertAction(title: "Отменить", style: .destructive, handler: nil)
            
            // Добавляем действия в алерт
            alert.addAction(deleteAction)
            alert.addAction(cancelAction)
            
            // Показываем алерт
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                if let topController = windowScene.windows.first?.rootViewController {
                    topController.present(alert, animated: true, completion: nil)
                }
            }
            
        }
    }
}




extension AllTenantViewController {
    //MARK: data sourse...
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        manager.dataTenantM.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableViewAllTenant.dequeueReusableCell(withIdentifier: "NewTenantCellVC", for: indexPath) as! NewTenantCellVC
        
        cell.labelObject.text = "  " + (manager.dataTenantM[indexPath.row].numbObjectTen ?? "") + "  "

        cell.labelAddress.text = modelData.addressObject(nameObject: cell.labelObject.text ?? "@") 
        
        let surName = manager.dataTenantM[indexPath.row].surnameTen ?? ""
        let name = manager.dataTenantM[indexPath.row].nameTen ?? ""
        let patronymic = manager.dataTenantM[indexPath.row].patronymicTen ?? ""
        let contractDate1 = manager.dataTenantM[indexPath.row].date1Contract ?? ""
        let contractDate2 = manager.dataTenantM[indexPath.row].date2Contract ?? ""
    //    let numContract = manager.dataTenantM[indexPath.row].contractNuber ?? ""
        let sumRent = manager.dataTenantM[indexPath.row].rentSumm ?? ""
     //   let depoz = manager.dataTenantM[indexPath.row].depositTen ?? ""
        
        
        cell.summRent.text = " " + sumRent + " ₽".loc()
        cell.dateContract.text = " c ".loc() + contractDate1 + " по ".loc() + contractDate2
        cell.name.text = " " + surName + " " + name + " " + patronymic
        
        cell.labelNotes.text = manager.dataTenantM[indexPath.row].noteTenant ?? ""
        
        
        
        return cell
    }
    
   

    
    // Метод нажатие на ячейку
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let nexVC = NewTenantViewController()
        nexVC.tenantData = manager.dataTenantM[indexPath.row]
        navigationController?.pushViewController(nexVC, animated: true)
       
    }
    
    // Метод удаления ячейки
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            // Создаем алерт для подтверждения удаления
            let alert = UIAlertController(title: "Подтверждение".loc(), message: "Вы уверены, что хотите удалить этого арендатора?\n Будет удалена помесячная информация о платежах, датах и показаниях счетчиков данного договора".loc(), preferredStyle: .alert)

            // Кнопка "Удалить"
            let deleteAction = UIAlertAction(title: "Удалить".loc(), style: .destructive) { _ in
                let ten = self.manager.dataTenantM[indexPath.row]
                   ten.deleteTenant()
                self.manager.dataTenantM.remove(at: indexPath.row)
                   tableView.deleteRows(at: [indexPath], with: .fade)
                
                    //удаляю все  уведомления, если нет дат для оплаты
                if self.manager.dataTenantM.count == 0 {
                       let center =  UNUserNotificationCenter.current()
                       center.removeAllPendingNotificationRequests()
                }
            }
            
            // Кнопка "Отменить"
            let cancelAction = UIAlertAction(title: "Отменить".loc(), style: .cancel, handler: nil)

            // Добавляем действия в алерт
            alert.addAction(deleteAction)
            alert.addAction(cancelAction)

            // Показываем алерт
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                if let topController = windowScene.windows.first?.rootViewController {
                    topController.present(alert, animated: true, completion: nil)
                }
            }
        }
    }
    
   

    
    func tableView(_ tableView: UITableView, titleForDeleteConfirmationButtonForRowAt indexPath: IndexPath) -> String? {
        return "Удалить".loc()
    }
    
    
}


//let ten = manager.dataTenantM[indexPath.row]
//   ten.deleteTenant()
//   manager.dataTenantM.remove(at: indexPath.row)
//   tableView.deleteRows(at: [indexPath], with: .fade)
//
//    //удаляю все  уведомления, если нет дат для оплаты
//   if manager.dataTenantM.count == 0 {
//       let center =  UNUserNotificationCenter.current()
//       center.removeAllPendingNotificationRequests()
