//
//  AllObjectViewController.swift
//  Empire
//
//  Created by Евгений Черников on 12.01.2025.
//

import UIKit

class AllObjectViewController: BaseViewController, UITableViewDataSource, UITableViewDelegate {
    
    private let manager = ManagerCoreData.shared // менеджер имеет доступ ко  всем данныем
    var objectData: DataObjects?
    
 //   let subscriptionManager = SubscriptionManager()
  
    private let baseViewController = BaseViewController()
    private let factoryLabels = FactoryLabels()
    private let tableViewAllObject = UITableView()
    private let factoryButton = FactoryButton()
    
    private var calendarViewController = CalendarViewController()
    private var pay = "no"
    
    private var purchaseManager = PurchaseManager() //00
    
    var arrayPhoto = [Data]()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateUI()
        view.backgroundColor = .white
      
        
        manager.fetchAllObject()
        // arrayPhoto = objectData?.photoObject ?? []
        
        
        setupAllObject()
        
        baseViewController.tapCalendarClouser = { [weak self] in self?.navigateToCalendar() }
        baseViewController.tapObjectClouser   = { [weak self] in self?.navigateToObject()   }
        baseViewController.tapPersonClouser   = { [weak self] in self?.navigateToPerson()   }
        baseViewController.tapActionClouser   = { [weak self] in self?.navigateToAction()   }
    }
    
    override func viewWillAppear(_ animated: Bool) {  // обновление данных перед появлением экрана
        manager.fetchAllObject()
        tableViewAllObject.reloadData()
        
        DispatchQueue.main.async {
   //         self.showCurrentSubscriptions()
        }
    }
    
    
    //MARK: все элементы
    private func setupAllObject(){
        
        let _ =  baseViewController.makeFooter(addView: view) // footter
        
        // label top
        let topLab = factoryLabels.labelTop(addView: view)
        topLab.text = "В С Е  О Б Ъ Е К Т Ы".loc()
        
        //setting table view
        view.addSubview(tableViewAllObject)
        tableViewAllObject.translatesAutoresizingMaskIntoConstraints = false
        tableViewAllObject.backgroundColor = .white
        tableViewAllObject.dataSource = self
        tableViewAllObject.delegate = self
        tableViewAllObject.register(AllOblectCellVC.self, forCellReuseIdentifier: "AllOblectCellVC")
        tableViewAllObject.separatorStyle = .none
        //  tableViewAllObject.allowsSelection = false
        
        tableViewAllObject.topAnchor.constraint(equalTo: view.topAnchor, constant: 110).isActive = true
        tableViewAllObject.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 5).isActive = true
        tableViewAllObject.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -5).isActive = true
        tableViewAllObject.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -130).isActive = true
        
        //кнопка
        let button = factoryButton.button(addSub: view, text: "Добавить объект".loc())
        button.addTarget(self, action: #selector(tapBut), for: .touchUpInside)
    }
    
    
    /// запрос получение текущих подписок
    private func updateUI() {
            
        let info = UserDefaults.standard.string(forKey: "pay") ?? "0"
            
            if info == "yes" {
                print( "Cпасибо что остаетесь с нами (object)")
                self.pay = "yes"
            }
            if info == "no" {
                print( "Нет действующих подписок (object)")
                self.pay = "no"
            }
        if info == "0" {
            print( "!!!нет информации в user defaults --  object!!!")
           
        }
        }
   
    
    
    @objc func tapBut() {
        if  pay == "yes" {
            let vc = NewObjectVC()
            navigationController?.pushViewController(vc, animated: true)
            // Запуск вибрации
            let generator = UIImpactFeedbackGenerator(style: .rigid)
            generator.impactOccurred()
        }
        
        if  pay == "no" && manager.dataObjectM.count == 0 {
                let vc = NewObjectVC()
                navigationController?.pushViewController(vc, animated: true)
                // Запуск вибрации
                let generator = UIImpactFeedbackGenerator(style: .rigid)
                generator.impactOccurred()
            }
        
        if  pay == "no" && manager.dataObjectM.count >= 1 {
            // Создаем алерт для подтверждения удаления
            let alert = UIAlertController(title: "Требуется подписка", message: "Возможность добавлять неограниченное количество объектов и арендаторов доступна по подписке", preferredStyle: .alert)
            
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

extension AllObjectViewController {
    
    //MARK: T A B L E
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        manager.dataObjectM.count
    }
    
 
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableViewAllObject.dequeueReusableCell(withIdentifier: "AllOblectCellVC", for: indexPath) as! AllOblectCellVC
        //      cell.indexPatch = indexPath.row
  
        cell.labelObject.text = "    " + (manager.dataObjectM[indexPath.row].numberObject ?? "") + "    "
        cell.labelAddress.text =  (manager.dataObjectM[indexPath.row].adressObject ?? " ") + " "
        cell.labelNotes.text =  (manager.dataObjectM[indexPath.row].noteObject ?? " ") + " "
        cell.arrayPhoto = self.manager.dataObjectM[indexPath.row].photoObject ?? []
        return cell
    }
    
    //MARK: нажатие на ячейку
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let vc = NewObjectVC()
        vc.objectData = manager.dataObjectM[indexPath.row]    // нажатием мы загружаем данные по инексу в objectData ячейки
        navigationController?.pushViewController(vc, animated: true)
    }
    
    // Метод удаления ячейки
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            let obj = manager.dataObjectM[indexPath.row]
            obj.deleteObject()
            manager.dataObjectM.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .fade)
            // Запуск вибрации
            let generator = UIImpactFeedbackGenerator(style: .rigid)
            generator.impactOccurred()
        }
    }
    
    func tableView(_ tableView: UITableView, titleForDeleteConfirmationButtonForRowAt indexPath: IndexPath) -> String? {
        return "Удалить".loc()
    }
    
}


extension AllObjectViewController {
    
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
    
}
