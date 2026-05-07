//
//  CalendarViewController.swift
//  Empire
//
//  Created by Евгений Черников on 12.01.2025.
//

import UIKit
import UserNotifications
import StoreKit
import Observation


struct CurrentpaymentInfo{
    var tarif: String
    var duration: String
    var isSubscribed: Bool
    var discription: String
    
    
    init(tarif: String, duration: String, isSubscribed: Bool, discription: String) {
        self.tarif = tarif
        self.duration = duration
        self.isSubscribed = isSubscribed
        self.discription = discription
    }
}

class CalendarViewController: BaseViewController, UITableViewDataSource, UITableViewDelegate, UITextViewDelegate {
    
    private var purchaseManager = PurchaseManager() //00
    public var pay = "no"
    
    private let notifications = Notifications()
    private let factoryButton = FactoryButton()
    private let factoryUiview = FactoryUiview()
    private let factoryAnmatet = FactoryAnmatet()
    
    let factoryLabels = FactoryLabels()
    private var baseViewController = BaseViewController()
    private var tableCalendar = UITableView()
    private var botConst = NSLayoutConstraint()
    
    private let modelData = ModelData()
    
    private var textView = UITextView()
    private var labelNotes = UILabel()
    
    private var constr1 = NSLayoutConstraint()
    private var constr2 = NSLayoutConstraint()
    private var constr3 = NSLayoutConstraint()
    private var constr4 = NSLayoutConstraint()
    
    private var arrayAllMonth = [[String]]()
    private var arrayFinal = [String]()
    private let butSubs = UIButton()
    
    private var arrayForNotes = ["", "", ""]
    
    var hasNotified2 = false
    private var topLab = UILabel()
    
    var indexPatch = IndexPath()
    var dataNotes = ["", "", ""]
    
    private let viewWhisSubInfo = UIView()
    private let backSubInfoView = UIView()
    
    private var btnBack = UIButton()
    private var card1 = UIView()
    private var card2 = UIView()
    
    private var info = CurrentpaymentInfo(tarif: "", duration: "", isSubscribed: false, discription: "")
    private var infoYear = CurrentpaymentInfo(tarif: "", duration: "", isSubscribed: false, discription: "")
    private var infoMonth = CurrentpaymentInfo(tarif: "", duration: "", isSubscribed: false, discription: "")
    
    private var  tariff = UILabel()
    private var  tariffDiscript = UILabel()
    private var  priceMonth = String()
    private var  priceYear = String()
    
    private var labelChoose = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        //    SKPaymentQueue.default().add(SubscriptionManager.shared)
        //    self.showCurrentSubscriptions()
        //  self.restoreSubscriptions()
        purchaseManager = PurchaseManager()
        
        loadProducts() // загрузка продуктов
        
        updatePurchasedProducts()  // Обновление покупок
        
        setupAllObject()
        
        deleteLastNotification()
        
        baseViewController.tapCalendarClouser = { [weak self] in self?.navigateToCalendar() }
        baseViewController.tapObjectClouser   = { [weak self] in self?.navigateToObject()   }
        baseViewController.tapPersonClouser   = { [weak self] in self?.navigateToPerson()   }
        baseViewController.tapActionClouser   = { [weak self] in self?.navigateToAction()   }
        
        upTextForKeyboard()
        setButNotes()
        self.setViewWhisSubInfo()
        setButtonSubscribe()
        
        requestNotificationPermission()
        loadNotes()
        // fetchPendingNotifications() // показать список всех уведомлений
        checkForAppUpdate()
        //  showUpdateAlert()
        
        
        
        Task {
            await sett()
        }
        
    }
    
    /// загрузка продуктов
    private func loadProducts() {
        Task { @MainActor in // Убедитесь, что выполняется в главном потоке
            do {
                try await purchaseManager.loadProducts()
                print("Загружено \(purchaseManager.products.count) продуктов")
                updateUI()
            } catch {
                print("Ошибка загрузки продуктов: \(error)")
            }
        }
    }
    
    
    func setProduct() async {
        do {
            
            try await purchaseManager.loadProducts()
            if self.purchaseManager.products.count > 1 {
                // Теперь можно безопасно обращаться к продуктам
                let productMounth = self.purchaseManager.products[0]
                let productYear = self.purchaseManager.products[1]
                
                print("число продуктов = \(self.purchaseManager.products.count)")
                print("productMounth = \(productMounth.displayName)")
                print("productYear = \(productYear.displayName)")
                print("productMounth = \(productMounth.displayPrice)")
                print("productYear = \(productYear.displayPrice)")
            }
        } catch {
            // Обработка ошибок
            print("Ошибка при загрузке продуктов: \(error)")
        }
    }
    
    
    
    
    /// обработка покупок = оновить ui и функции
    func updateUI() {
        print("вызов функции - установки yes - no")
        
        if purchaseManager.hasUnlockedPro {
            
            let x = purchaseManager.purchasedProductIDs
            print("действует подписка 111 \(x)")
            
            print( "Cпасибо что остаетесь с нами (calendar)")
            pay = "yes"
            UserDefaults.standard.set("yes", forKey: "pay")
            
            backVCTop1()
            view.layoutSubviews()
            
        } else {
            print( "нет подписок сука! (calendar)")
            //             pay = "no"
            //             UserDefaults.standard.set("no", forKey: "pay")  /// это вернуть чтобы реализовать платные подписки
            pay = "yes"
            UserDefaults.standard.set("yes", forKey: "pay")
        }
    }
    
    
    
    private func updatePurchasedProducts() {
        Task {
            await purchaseManager.updatePurchasedProducts()
            updateUI()
        }
    }
    
    
    override func viewWillAppear(_ animated: Bool) {  // обновление данных перед появлением экрана
        //      getDataArrayNotes()
        createDataForCalendar()
        tableCalendar.reloadData()
        
        if tableCalendar.numberOfRows(inSection: 0) > 1 {
            let indexPath = IndexPath(row: 1, section: 0)
            tableCalendar.scrollToRow(at: indexPath, at: .top, animated: true)
        }
    }
    
    func deleteLastNotification() { //удаляю все старые уведомления
        let center = UNUserNotificationCenter.current()
        center.removeAllPendingNotificationRequests()
    }
    
    func loadNotes() {
        if let savedNotes = UserDefaults.standard.array(forKey: "notCalendar") as? [String] {
            dataNotes = savedNotes
        }
    }
    
    // Обновление текста заметки (сохранение)
    func updateNoteAtIndex(_ index: Int, with text: String) {
        dataNotes[index] = text
        UserDefaults.standard.set(dataNotes, forKey: "notCalendar")
    }
    
    override func viewDidLayoutSubviews() { // действия после загрузки всех вью
        super.viewDidLayoutSubviews()
        reloadTableView()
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
    
    private func reloadTableView() {
        tableCalendar.reloadData()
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
    
    //MARK: загрузка всех объектов
    func setupAllObject(){
        
        let _ =  baseViewController.makeFooter(addView: view) // мой хедер
        
        //MARK: топ лейбл
        topLab = factoryLabels.labelTop(addView: view)
        topLab.text = "К А Л Е Н Д А Р Ь".loc()
        
        //MARK: НАСТРОЙКА ТАБЛИЦЫ
        view.addSubview(tableCalendar)
        tableCalendar.translatesAutoresizingMaskIntoConstraints = false
        tableCalendar.dataSource = self
        tableCalendar.delegate = self
        tableCalendar.backgroundColor = .white
        tableCalendar.register(CalendarCellVC.self, forCellReuseIdentifier: "CalendarCellVC") // cell
        tableCalendar.topAnchor.constraint(equalTo: view.topAnchor, constant: 110).isActive = true
        tableCalendar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0).isActive = true
        tableCalendar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0).isActive = true
        botConst = tableCalendar.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -75)
        botConst.isActive = true
        tableCalendar.rowHeight = UITableView.automaticDimension
        tableCalendar.estimatedRowHeight = 500
    }
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    
    //MARK: кнопка заметок
    func setButNotes() {
        let butNot = UIButton()
        butNot.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(butNot)
        let image = UIImage(systemName: "list.dash.header.rectangle")?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 35, weight: .regular))
        butNot.setImage(image, for: .normal)
        butNot.tintColor = .darkGrenCollor
        butNot.centerYAnchor.constraint(equalTo: topLab.centerYAnchor).isActive = true
        butNot.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30).isActive = true
        butNot.widthAnchor.constraint(equalToConstant: 50).isActive = true
        butNot.heightAnchor.constraint(equalToConstant: 50).isActive = true
        
        butNot.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapNot)))
    }
    
    @objc func tapNot() {
        let vc = NoteTableVC()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    
    ///MARK: view с инфор о  подписках
    func setViewWhisSubInfo() {
        
        view.addSubview(backSubInfoView)
        backSubInfoView.backgroundColor = .white.withAlphaComponent(0.95)
        backSubInfoView.layer.cornerRadius = 20
        backSubInfoView.clipsToBounds = true
        
        backSubInfoView.snp.makeConstraints { make in
            make.top.equalTo(self.view.snp.top).offset(0)
            make.left.equalTo(self.view.snp.right).offset(0)
            make.width.equalTo(self.view.frame.width)
            make.height.equalTo(self.view.frame.height)
        }
        
        let scrollAll = UIScrollView()
        backSubInfoView.addSubview(scrollAll)
        scrollAll.translatesAutoresizingMaskIntoConstraints = false
        scrollAll.topAnchor.constraint(equalTo: view.topAnchor, constant: 30).isActive = true
        scrollAll.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -20).isActive = true
        scrollAll.leadingAnchor.constraint(equalTo: view.leadingAnchor).isActive = true
        scrollAll.trailingAnchor.constraint(equalTo: view.trailingAnchor).isActive = true
        scrollAll.alwaysBounceVertical = true
        scrollAll.delegate = self
        scrollAll.alwaysBounceHorizontal = false
        scrollAll.showsHorizontalScrollIndicator = false
        scrollAll.alwaysBounceHorizontal = false
        
        
        //MARK: контент вью
        let contentView = UIView()
        scrollAll.addSubview(contentView)
        contentView.translatesAutoresizingMaskIntoConstraints = false
        contentView.backgroundColor = .clear
        contentView.topAnchor.constraint(equalTo: scrollAll.topAnchor).isActive = true
        contentView.bottomAnchor.constraint(equalTo: scrollAll.bottomAnchor, constant: 0).isActive = true
        contentView.leadingAnchor.constraint(equalTo: scrollAll.leadingAnchor).isActive = true
        contentView.trailingAnchor.constraint(equalTo: scrollAll.trailingAnchor).isActive = true
        contentView.widthAnchor.constraint(equalTo: scrollAll.widthAnchor).isActive = true
        contentView.heightAnchor.constraint(equalToConstant: 910).isActive = true
        
        
        contentView.addSubview(viewWhisSubInfo)
        viewWhisSubInfo.backgroundColor = .viewSubscribe.withAlphaComponent(0.97)
        viewWhisSubInfo.layer.cornerRadius = 20
        viewWhisSubInfo.clipsToBounds = true
        
        viewWhisSubInfo.snp.makeConstraints { make in
            make.top.equalTo(contentView.snp.top).offset(0)
            make.height.equalTo(850)
            make.left.equalTo(contentView.snp.left).offset(10)
            make.right.equalTo(contentView.snp.right).offset(-10)
        }
        //кнопка назад
        btnBack =  factoryButton.buttonBack(addView: viewWhisSubInfo, text: "назад".loc())
        btnBack.leadingAnchor.constraint(equalTo: viewWhisSubInfo.leadingAnchor, constant: 5).isActive = true
        btnBack.topAnchor.constraint(equalTo: viewWhisSubInfo.topAnchor, constant: 5).isActive = true
        btnBack.addTarget(self, action: #selector(backVCTop1), for: .touchUpInside)
        btnBack.tintColor = .backCollor
        btnBack.setTitleColor(.backCollor, for: .normal)
        btnBack.setTitleColor(.backCollor.withAlphaComponent(0.6), for: .highlighted)
        
        //лейбл топ
        let labelObject = factoryLabels.labelButton2(addView: viewWhisSubInfo, collor: .clear, text: "Текущий тариф:".loc(), collorText: .backCollor)
        labelObject.topAnchor.constraint(equalTo: btnBack.bottomAnchor, constant: 5).isActive = true
        labelObject.centerXAnchor.constraint(equalTo: viewWhisSubInfo.centerXAnchor).isActive = true
        labelObject.font = .systemFont(ofSize: 20, weight: .bold)
        
        //лейбл type tariff
        tariff = factoryLabels.labelButton2(addView: viewWhisSubInfo, collor: .clear, text: "P R E M I U M"/*info.tarif*/, collorText: .yellow)
        tariff.topAnchor.constraint(equalTo: labelObject.bottomAnchor, constant: 5).isActive = true
        tariff.centerXAnchor.constraint(equalTo: viewWhisSubInfo.centerXAnchor).isActive = true
        tariff.font = .systemFont(ofSize: 25, weight: .bold)
        
        //лейбл описание tariff
        tariffDiscript = factoryLabels.labelButton2(addView: viewWhisSubInfo, collor: .clear, text: "Неограниченное число объектов и арендаторов".loc()/*info.discription + "\n" + info.duration*/ , collorText: .backCollor)
        tariffDiscript.topAnchor.constraint(equalTo: tariff.bottomAnchor, constant: 5).isActive = true
        tariffDiscript.leadingAnchor.constraint(equalTo: viewWhisSubInfo.leadingAnchor, constant: 10).isActive = true
        tariffDiscript.trailingAnchor.constraint(equalTo: viewWhisSubInfo.trailingAnchor, constant: -10).isActive = true
        tariffDiscript.font = .systemFont(ofSize: 16, weight: .regular)
        tariffDiscript.textAlignment = .center
        
        //лейбл Choose
        labelChoose = factoryLabels.labelButton2(addView: viewWhisSubInfo, collor: .clear, text: "Выбрать тариф:".loc(), collorText: .backCollor)
        labelChoose.topAnchor.constraint(equalTo: tariffDiscript.bottomAnchor, constant: 45).isActive = true
        labelChoose.centerXAnchor.constraint(equalTo: viewWhisSubInfo.centerXAnchor).isActive = true
        labelChoose.font = .systemFont(ofSize: 20, weight: .bold)
        
        ////------------------------- cards
        // top карточка
        self.card1 = self.factoryUiview.createViewForCardSubscribe(addView: self.viewWhisSubInfo, addLabel: self.labelChoose, y: 25, leftView: self.viewWhisSubInfo, textTop: "PRO".loc(), textDuration: "1 год".loc(), textDiscription: "Неограниченное число объектов и арендаторов".loc(), textPrice: "4000 руб", textPriceLast: "6000 руб")
        self.card1.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(self.tap1Subscr_1_YEAR)))
        
        
        // bot карточка
        self.card2 = self.factoryUiview.createViewForCardSubscribe(addView: self.viewWhisSubInfo, addLabel: self.labelChoose, y: 225, leftView: self.viewWhisSubInfo, textTop: "PRO".loc(), textDuration: "1 месяц".loc(), textDiscription: "Неограниченное число объектов и арендаторов".loc(), textPrice: "500 руб.", textPriceLast: "")
        self.card2.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(self.tap1Subscr_1_MONTH)))
        
        
        //кнопка восстановления покупок
        let restorePurchasesBtn = UIButton()
        viewWhisSubInfo.addSubview(restorePurchasesBtn)
        restorePurchasesBtn.tintColor = .blue
        restorePurchasesBtn.backgroundColor = .white
        restorePurchasesBtn.layer.cornerRadius = 15
        restorePurchasesBtn.setTitle("   Восстановить покупки!   ".loc(), for: .normal)
        restorePurchasesBtn.setTitleColor(.blue, for: .normal)
        restorePurchasesBtn.titleLabel?.font = .systemFont(ofSize: 18)
        restorePurchasesBtn.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(restorePurchases)))
        
        restorePurchasesBtn.snp.makeConstraints { make in
            make.top.equalTo(labelChoose.snp.bottom).offset(450)
            make.centerX.equalTo(viewWhisSubInfo.snp.centerX)
            make.height.equalTo(40)
            make.width.equalTo(250)
        }
    }
    
    //MARK: кнопка вызова экрана подписок
    func setButtonSubscribe(){
        view.addSubview(butSubs)
        let image = UIImage(systemName: "person.crop.circle")?.withConfiguration(UIImage.SymbolConfiguration(pointSize: 35, weight: .regular))
        butSubs.setImage(image, for: .normal)
        butSubs.tintColor = .darkGrenCollor
        butSubs.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapSubs)))
        
        butSubs.snp.makeConstraints { make in
            make.centerY.equalTo(topLab.snp_centerYWithinMargins)
            make.right.equalTo(view.snp_rightMargin).offset(-10)
            make.height.equalTo(50)
            make.width.equalTo(50)
        }
    }
    
    func sett() async {
        print("-----------начало")
        do {
            // Ждем загрузки продуктов и обрабатываем возможные ошибки
            try await purchaseManager.loadProducts()
            print("-----------начало 2")
            if self.purchaseManager.products.count > 1{
                print("-----------начало 3")
                // Теперь можно безопасно обращаться к продуктам
                let arrayProd = self.purchaseManager.products.sorted { $0.price < $1.price }
                let productMounth = arrayProd[0]
                let productYear = arrayProd[1]
                
                print("число продуктов = \(self.purchaseManager.products.count)")
                print("productMounth = \(productMounth.displayName)")
                print("productYear = \(productYear.displayName)")
                print("productMounth = \(productMounth.displayPrice)")
                print("productYear = \(productYear.displayPrice)")
                
                let mounthPrice = String(productMounth.displayPrice).dropFirst()
                var montPr1 = Double(mounthPrice) ?? 10000
                
                montPr1 = montPr1 * 12
                let montPr = String(montPr1)
                
                let chart = (productMounth.displayPrice).prefix(1)
                // меняю интерфейс
                //                DispatchQueue.main.async {
                //                    // top карточка
                //                    self.card1 = self.factoryUiview.createViewForCardSubscribe(addView: self.viewWhisSubInfo, addLabel: self.labelChoose, y: 25, leftView: self.viewWhisSubInfo, textTop: "PRO".loc(), textDuration: "1 год".loc(), textDiscription: "Неограниченное число объектов и арендаторов".loc(), textPrice: productYear.displayPrice, textPriceLast: montPr + chart)
                //                    self.card1.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(self.tap1Subscr_1_YEAR)))
                //
                //
                //                    // bot карточка
                //                    self.card2 = self.factoryUiview.createViewForCardSubscribe(addView: self.viewWhisSubInfo, addLabel: self.labelChoose, y: 225, leftView: self.viewWhisSubInfo, textTop: "PRO".loc(), textDuration: "1 месяц".loc(), textDiscription: "Неограниченное число объектов и арендаторов".loc(), textPrice: productMounth.displayPrice, textPriceLast: "")
                //                    self.card2.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(self.tap1Subscr_1_MONTH)))
                //                }
                
                let x = purchaseManager.purchasedProductIDs
                print("действует подписка 22222222 \(x)")
                
                var currentDuration = ""
                
                x.contains("monthSubscribe01") ? (currentDuration = "1 month") : ()
                
                x.contains("year_subscribe_01") ? (currentDuration = "1 year") : ()
                
                let info = UserDefaults.standard.string(forKey: "pay") ?? "0"
                
                if info == "yes" {
                    print( "Cпасибо что остаетесь с нами (calendar)")
                    
                    //                    DispatchQueue.main.async {
                    //                        self.tariff.text = "PREMIUM" + "\n" + currentDuration
                    //                        self.tariffDiscript.text = "Возможность создать неограниченное число объектов\nВозможность создать неограниченное число арендаторов".loc()
                    //
                    //                    }
                }
                if info == "no" {
                    print( "Нет действующих подписок (calendar)")
                    
                    //                    DispatchQueue.main.async {
                    //                        self.tariff.text = "БАЗОВЫЙ".loc()
                    //                        self.tariffDiscript.text = "Возможность создать только один объект\nВозможность создать создать только одного арендатора".loc()
                    //
                    //                    }
                    
                }
                if info == "0" {
                    print( "!!!нет информации в user defaults --  calendar!!!")
                    
                    //                    DispatchQueue.main.async {
                    //                        self.tariff.text = "БАЗОВЫЙ"
                    //                        self.tariffDiscript.text = "Возможность создать только один объект\nВозможность создать создать только одного арендатора".loc()
                    //                    }
                } }
            //            self.card1 = self.factoryUiview.createViewForCardSubscribe(addView: self.viewWhisSubInfo, addLabel: self.labelChoose, y: 25, leftView: self.viewWhisSubInfo, textTop: "PRO".loc(), textDuration: "1 год".loc(), textDiscription: "Неограниченное число объектов и арендаторов".loc(), textPrice: "$55.99", textPriceLast: "")
            //            self.card1.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(self.tap1Subscr_1_YEAR)))
            //
            //
            //            // bot карточка
            //            self.card2 = self.factoryUiview.createViewForCardSubscribe(addView: self.viewWhisSubInfo, addLabel: self.labelChoose, y: 225, leftView: self.viewWhisSubInfo, textTop: "PRO".loc(), textDuration: "1 месяц".loc(), textDiscription: "Неограниченное число объектов и арендаторов".loc(), textPrice: "$5.55", textPriceLast: "")
            //            self.card2.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(self.tap1Subscr_1_MONTH)))
            //
        } catch {
            // Обработка ошибок
            print("----------Ошибка при загрузке продуктов: \(error)")
            //  DispatchQueue.main.async {
            //                // top карточка
            //                self.card1 = self.factoryUiview.createViewForCardSubscribe(addView: self.viewWhisSubInfo, addLabel: self.labelChoose, y: 25, leftView: self.viewWhisSubInfo, textTop: "P-R-O".loc(), textDuration: "1 год".loc(), textDiscription: "Неограниченное число объектов и арендаторов".loc(), textPrice: "$50.99", textPriceLast: "")
            //                self.card1.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(self.tap1Subscr_1_YEAR)))
            //
            //
            //                // bot карточка
            //                self.card2 = self.factoryUiview.createViewForCardSubscribe(addView: self.viewWhisSubInfo, addLabel: self.labelChoose, y: 225, leftView: self.viewWhisSubInfo, textTop: "P-R-O".loc(), textDuration: "1 месяц".loc(), textDiscription: "Неограниченное число объектов и арендаторов".loc(), textPrice: "$5.99", textPriceLast: "")
            //                self.card2.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(self.tap1Subscr_1_MONTH)))
            //           // }
        }
    }
    
    
    
    
    
    /// кнопка купить годовую подписку
    @objc func tap1Subscr_1_YEAR() {
        factoryAnmatet.animatedView(view: card1)
        print("число продуктов годовая = \(purchaseManager.products.count)")
        //   let product = purchaseManager.products
        if purchaseManager.products.count > 1 {
            
            let sortedProducts = purchaseManager.products.sorted {
                $0.price > $1.price
            }
            Task {
                do {
                    try await purchaseManager.purchase(sortedProducts[0])
                    updateUI()
                } catch {
                    print(error)
                }
            }
        }
    }
    
    /// кнопка купить месячную подписку
    @objc func tap1Subscr_1_MONTH() {
        factoryAnmatet.animatedView(view: card2)
        
        Task {
            do {
                // Загрузка продуктов
                try await purchaseManager.loadProducts()
                updateUI() // Обновление интерфейса после загрузки продуктов
            } catch {
                print("Ошибка при загрузке продуктов: \(error)")
            }
        }
        
        Task {
            do {
                print("Получение продуктов")
                let products = purchaseManager.products // Получение списка продуктов
                
                print("число продуктов месячная = \(products.count)")
                
                if products.count > 1 {
                    print("Сортировка продуктов по цене")
                    let sortedProducts = products.sorted { $0.price > $1.price }
                    
                    print("Попытка покупки второго продукта")
                    do {
                        try await purchaseManager.purchase(sortedProducts[1])
                        updateUI() // Обновление интерфейса после успешной покупки
                        print("Обновление интерфейса после успешной покупки")
                    } catch {
                        print("Ошибка при покупке: \(error)")
                    }
                }
            } catch {
                print("Ошибка при получении продуктов: \(error)")
            }
        }
    }
    
    
    
    /// кнопка восстановить покупки
    @objc  func restorePurchases() {
        print("Начато восстановление покупок")
        
        Task {
            do {
                print("Восстановление запрос")
                
                try await AppStore.sync()
            } catch {
                print("Восстановление ошибка")
                print(error)
            }
            print("Восстановление 1")
        }
        print("Восстановление 2 конец")
    }
    
    //нажал назад
    @objc func backVCTop1(){
        UIView.animate(withDuration: 0.5,
                       delay: 0,
                       usingSpringWithDamping: 0.4,
                       initialSpringVelocity: 0.5,
                       options: [],
                       animations: { [self] in
            self.backSubInfoView.snp.remakeConstraints { make in
                make.top.equalTo(self.view.snp.topMargin).offset(0)
                make.left.equalTo(self.view.snp_rightMargin).offset(40)
                make.width.equalTo(self.view.frame.width)
                make.height.equalTo(self.view.frame.height)
            }
            butSubs.isHidden = false
            self.view.layoutIfNeeded()
        })
    }
    
    //нажал на показать мои подписки
    @objc func tapSubs() {
        
        UIView.animate(withDuration: 0.5,
                       delay: 0,
                       usingSpringWithDamping: 1,
                       initialSpringVelocity: 0.5,
                       options: [],
                       animations: { [self] in
            self.backSubInfoView.snp.remakeConstraints { make in
                make.top.equalTo(self.view.snp.top).offset(0)
                make.left.equalTo(self.view.snp.left).offset(0)
                make.width.equalToSuperview()
                make.height.equalToSuperview()
            }
            butSubs.isHidden = true
            self.view.layoutIfNeeded()
        })
    }
    
    
    
    
    
    
    
    
    func createDataForCalendar() { // 0 - 1 = текущий год и месяц
        // 2 - 3 = предыдущий год и месяц
        // 4 - 5 = следующие год и месяц
        let carrentMonth = modelData.createdDaysOfMonth2(year: modelData.currentDate2()[0], month: modelData.currentDate2()[1]) // эта функция формирует массив для текущего месяца
        
        let nextMonth = modelData.createdDaysOfMonth2(year: modelData.currentDate2()[4], month: modelData.currentDate2()[5]) // эта функция формирует массив для текущего месяца
        
        let previousMonth = modelData.createdDaysOfMonth2(year: modelData.currentDate2()[2], month: modelData.currentDate2()[3]) // эта функция формирует массив для текущего месяца
        
        arrayAllMonth = [previousMonth, carrentMonth, nextMonth]
        
        //  arrayFinal = self.modelData.generateArrayWithMarksPayRentComun(arrayMonth: arrayAllMonth[0]) // добавляет в массив события
    }
    //
}


extension CalendarViewController {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        arrayAllMonth.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CalendarCellVC", for: indexPath) as! CalendarCellVC
        
        cell.labelMouth.text = modelData.nameMonth(date: modelData.currentDate()[indexPath.row])
        
        cell.sizeSquerDays = (view.frame.width / 6) - 10
        
        cell.arrayCell = modelData.linesArrayForCalebdar() // [2, 7, 7, 7, 7, 1] = 31 days
        //     print("нунунунунун проверка =  \(modelData.linesArrayForCalebdar())" )
        
        cell.arrayValue = self.modelData.generateArrayWithMarksPayRentComun(arrayMonth: arrayAllMonth[indexPath.row])[indexPath.row]
        
        cell.textView.text = dataNotes[indexPath.row]//"+"//arrayForNotes[indexPath.row] // тут в массиве 3 элемента и ячеек тоже 3 ()
        
        // Обработка изменения текста
        cell.onTextChange = { [weak self] text in
            self?.updateNoteAtIndex(indexPath.row, with: text)
        }
        
        
        
        return cell
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    
    
    //MARK: контроль вводимых данных в текст поле
    func textViewDidChange(_ textView: UITextView) {
        
        let text = textView.text ?? ""
        
        // Подсчет количества строк
        let numberOfLines = text.components(separatedBy: .newlines).count
        
        // Ограничение количества строк до 10
        if numberOfLines > 10 {
            let lines = text.components(separatedBy: .newlines)
            let limitedText = lines.prefix(10).joined(separator: "\n")
            textView.text = limitedText
            // Установка курсора в конец текста
            textView.selectedTextRange = textView.textRange(from: textView.endOfDocument, to: textView.endOfDocument)
        }
        
        // Создание атрибутированной строки
        let attributedString = NSMutableAttributedString(string: text)
        
        // Устанавливаем базовые атрибуты для всего текста
        let attributes: [NSAttributedString.Key: Any] = [
            .font: UIFont.systemFont(ofSize: 16),
            .foregroundColor: UIColor.black
        ]
        attributedString.addAttributes(attributes, range: NSRange(location: 0, length: attributedString.length))
        
        // Паттерн для поиска цифр
        let patternDigits = "[0-9]"
        let regexDigits = try? NSRegularExpression(pattern: patternDigits)
        
        // Нахождение совпадений для цифр
        let matchesDigits = regexDigits?.matches(in: text, range: NSRange(location: 0, length: text.utf16.count))
        
        for match in matchesDigits ?? [] {
            attributedString.addAttribute(.foregroundColor, value: UIColor.blue, range: match.range) // Цвет для цифр
            attributedString.addAttribute(.font, value: UIFont.boldSystemFont(ofSize: 16), range: match.range) // Шрифт для цифр
        }
        // Установка атрибутированного текста в текстовое поле
        textView.attributedText = attributedString
        
    }
    
    
    // MARK: при скроле вниз - убрать клавиатуру
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offsetY = scrollView.contentOffset.y
        if offsetY <= -40 && !hasNotified2 {
            hasNotified2 = true
            //   print("убрать клавиатуру + сохранить заметку")
            /// save notes
            
        } else if offsetY > -40 {
            hasNotified2 = false
        }
    }
    
    
    func upTextForKeyboard() {
        // MARK: для поднятия текстового поля от клавиатуры
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(_:)), name: UIResponder.keyboardWillShowNotification, object: nil)
        
        // MARK: для опускания текстового поля от клавиатуры
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(_:)), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    // MARK: поднятие текстового поля после открытия клавиатуры
    @objc func keyboardWillShow(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let keyboardSize = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue else { return }
        
        let keyboardFrame = keyboardSize.cgRectValue
        let keyboardHeight = keyboardFrame.height
        
        UIView.animate(withDuration: 0.4) {
            let contentInsets = UIEdgeInsets(top: 0, left: 0, bottom: keyboardHeight, right: 0)
            self.tableCalendar.contentInset = contentInsets
            self.tableCalendar.scrollIndicatorInsets = contentInsets
            
            // Получаем текущее активное текстовое поле
            if let activeTextView = self.view.firstResponder as? UITextView {
                // Преобразуем координаты текстового поля в координаты таблицы
                let textViewPosition = activeTextView.convert(CGPoint.zero, to: self.tableCalendar)
                if let indexPath = self.tableCalendar.indexPathForRow(at: textViewPosition) {
                    self.tableCalendar.scrollToRow(at: indexPath, at: .middle, animated: true)
                }
            }
        }
    }
    
    // MARK: скрытие клавиатуры и возврат ленты после скрытия клавиатуры
    @objc func keyboardWillHide(_ notification: Notification) {
        UIView.animate(withDuration: 0.4) {
            let contentInsets = UIEdgeInsets.zero
            self.tableCalendar.contentInset = contentInsets
            self.tableCalendar.scrollIndicatorInsets = contentInsets
        }
    }
    
    
    
}

// MARK: Расширение для получения индекса ячейки по текстовому полю
extension UIView {
    var firstResponder: UIResponder? {
        if self.isFirstResponder {
            return self
        }
        for subview in self.subviews {
            if let responder = subview.firstResponder {
                return responder
            }
        }
        return nil
    }
}


///     УВЕДОМЛЕНИЕ ОБ ОБНОВЛЕНИИ___________________________________

extension CalendarViewController{
    // id app 6742255657
    func checkForAppUpdate() {
        guard let url = URL(string: "https://itunes.apple.com/lookup?bundleId=-.0.Empire") else { return }
        print("пошла 1")
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            
            guard let data = data, error == nil else {
                print("Ошибка при получении данных: \(error?.localizedDescription ?? "Неизвестная ошибка")")
                return
            }
            
            do {
                print("пошла 2")
                if let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any],
                   let results = json["results"] as? [[String: Any]],
                   let appStoreVersion = results.first?["version"] as? String {
                    print("пошла 100")
                    self.compareVersions(appStoreVersion: appStoreVersion)
                }
            } catch {
                print("Ошибка при парсинге JSON: \(error.localizedDescription)")
            }
        }
        print("пошла 3")
        task.resume()
    }
    
    func compareVersions(appStoreVersion: String) {
        print("пошла 4")
        let currentVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String
        
        if let currentVersion = currentVersion, currentVersion < appStoreVersion {
            DispatchQueue.main.async {
                self.showUpdateAlert()
                print("пошла 5")
            }
        }
    }
    
    func showUpdateAlert() {
        print("пошла 6")
        let alert = UIAlertController(title: "Обновление доступно".loc(),
                                      message: "Пожалуйста, обновите приложение в App Store.".loc(),
                                      preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Перейти в App Store".loc(), style: .default, handler: { _ in
            if let url = URL(string: "itms-apps://itunes.apple.com/app/id6742255657") {
                UIApplication.shared.open(url)
                print("пошла 7")
            }
        }))
        
        alert.addAction(UIAlertAction(title: "Отмена".loc(), style: .cancel, handler: nil))
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            if let topController = windowScene.windows.first?.rootViewController {
                topController.present(alert, animated: true, completion: nil)
                print("пошла 8")
            }
        }
        
    }
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        checkForAppUpdate()
        print("пошла 9")
        return true
    }
}
