//
//  Notifications.swift
//  Empire
//
//  Created by Евгений Черников on 16.02.2025.
//
//import SnapKit
import Foundation
import UserNotifications

class Notifications {
    
    private let modelData = ModelData()
    private let manager = ManagerCoreData.shared
    
    func qq() {
        
        var array = [[(String, String)]]()
        
        manager.fetchAllTennants()
        if manager.dataTenantM.count > 0 {
            for i in 0..<manager.dataTenantM.count {
                for j in 0..<(manager.dataTenantM[i].controlInfoArray?.count ?? 0) {
                    
                    let x1 = ( "RentSumm" , manager.dataTenantM[i].controlInfoArray?[j][4]  ?? "")   // сумма аренды
                    let x6 =  ( "ComunSumm" ,manager.dataTenantM[i].controlInfoArray?[j][6] ?? ""  ) // сумма жкх
                    
                    let x3 =  ( "аренды".loc() ,manager.dataTenantM[i].controlInfoArray?[j][1]  ?? "") // оплачено или нет (аренда)
                    let x4 =  ( "ЖКХ".loc() ,manager.dataTenantM[i].controlInfoArray?[j][2]  ?? "" )// оплачено или нет (жкх)
                    
                    let x5 =  ( "ЖКХ".loc() ,manager.dataTenantM[i].controlInfoArray?[j][7] ?? "" )  // дата жкх
                    let x2 =  ( "Аренда".loc() ,manager.dataTenantM[i].controlInfoArray?[j][5] ?? "" )  // дата Аренды
                    
                    let x777 = ( "имя объекта" ,manager.dataTenantM[i].numbObjectTen ?? "" )  // номер обеъкта
                   
                    
                    
                    let array2 = [x3, x2, x1, x777]
                    let array3 = [x4, x5, x6, x777]
                    array.append(array2)
                    array.append(array3)
                    
                }
            }
            //            print(" тут массив массивов со всеми данными оплат - \(array)")
            
            var arrayFinal = [[(String, String)]]()
            for i in  0..<array.count {
                
                if array[i][0].1 == "не оплачено".loc()  {
                    if array[i][1].1 != "" {
                        arrayFinal.append(array[i])
                    }
                }
            }
            
                        print(" тут массив не оплаченых значений - \(arrayFinal)")
            //
            //            [[("PayRent", "не оплачено"), ("DateRent", "17.02.25"), ("RentSumm", "1")],
            //             [("PayComun", "не оплачено"), ("DateComun", "26.02.25"), ("ComunSumm", "2")],
            // var arrayPreviousDate = [[String]]()
           // var arrayFutireDate = [[String]]()
            //             [("PayRent", "не оплачено"), ("DateRent", "02.03.25"), ("RentSumm", "0")]]
            
            // Форматтер для преобразования строки в Date
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "dd.MM.yy" // Указываем формат даты
            dateFormatter.timeZone = TimeZone(abbreviation: "UTC") // Устанавливаем часовой пояс на UTC

            // Получаем текущую дату
            let currentDate = Date()

            var arrayPreviousDate = [[String]]()
            var arrayFutireDate = [[String]]()

            // Получаем компоненты текущей даты
            let calendar = Calendar.current
            let currentComponents = calendar.dateComponents([.year, .month, .day], from: currentDate)

            for i in 0..<arrayFinal.count {
                if let date = dateFormatter.date(from: arrayFinal[i][1].1) {
                    // Получаем компоненты даты из строки
                    let dateComponents = calendar.dateComponents([.year, .month, .day], from: date)
                    
                    // Сравниваем только по годам, месяцам и дням
                    if let dateYear = dateComponents.year, let currentYear = currentComponents.year,
                       let dateMonth = dateComponents.month, let currentMonth = currentComponents.month,
                       let dateDay = dateComponents.day, let currentDay = currentComponents.day {
                        
                        if (dateYear < currentYear) || (dateYear == currentYear && dateMonth < currentMonth) || (dateYear == currentYear && dateMonth == currentMonth && dateDay < currentDay) {
                            
                            
                            let x1 = arrayFinal[i][1].1 // дата
                            let x2 = arrayFinal[i][1].0 // рента или жкх
                            let x3 = arrayFinal[i][2].1 // сумма
                            let x4 = arrayFinal[i][3].1 // имя объекта
                            let arr = [x1, x2, x3, x4]
                            arrayPreviousDate.append(arr)
                            
                        } else {
                            
                            // Вычисляем оставшееся время
                            let remainingTime = date.timeIntervalSince(currentDate)
                            let days = Int(remainingTime / (24 * 3600))
                            let hours = Int((remainingTime.truncatingRemainder(dividingBy: 86400)) / 3600)
                            
                            let x1 = arrayFinal[i][1].1 // дата
                            let x2 = arrayFinal[i][1].0 // рента или жкх
                            let x3 = arrayFinal[i][2].1 // сумма
                            let day = String(days) // дней и часов до события
                            let hour = String(hours)  //дней и часов до события
                            let x4 = arrayFinal[i][3].1 // имя объекта
                            
                            let arr = [x1, x2, x3, day ," дней".loc(), hour ," часов".loc(), x4]
                            arrayFutireDate.append(arr)
                        }
                    }
                }
            }
         //   print("прошлые события = \(arrayPreviousDate)") // которые не оплачены
       //     print("будущие события = \(arrayFutireDate)")   // которые не оплачены

            
            /// если есть просрочки (не оплаченные) то выйдет уведомление об этом один раз
            if arrayPreviousDate.count > 0 {
                notificationLastAction()
            }
            
            /// если есть события предстоящие не оплаченные
            if arrayFutireDate.count > 0 {
                let dateFormatter = DateFormatter()
                dateFormatter.dateFormat = "dd.MM.yy" // Указываем формат даты
                
                // Сортируем массив
                let sortedDataArray = arrayFutireDate.sorted { (firstArray, secondArray) -> Bool in
                    guard let firstDate = dateFormatter.date(from: firstArray[0]),
                          let secondDate = dateFormatter.date(from: secondArray[0]) else {
                        return false
                    }
                    return firstDate < secondDate
                }
                
    //    print("массив приходит вот этот \(sortedDataArray)")
                
                for i in 0..<sortedDataArray.count {
                        let x1 = sortedDataArray[i][0]  // date
                        let x2 =  sortedDataArray[i][1] // rent / commun
                        let x3 = sortedDataArray[i][2]  // summa
                        let xName = sortedDataArray[i][7]  // имя объекта

                //        let text = "Оплата " + x2 + ": " + x1 + "\nна сумму: " + x3 + " руб."
                        //   "20.04.25" + время получения = это x1
                        let dateFormatter = DateFormatter()
                           dateFormatter.dateFormat = "dd.MM.yy"
                           
                        let date = dateFormatter.date(from: x1) ?? Date() /// x1 - время из  каждого массива
                           
                           let calendar = Calendar.current
                           let components = calendar.dateComponents([.year, .month, .day], from: date)

                
                    ///________________________________________________________________________________________
                  
                    if x2 == "Аренда".loc() { ///(если это аренда)
                            
                        var dateComponents1 = DateComponents() // за 1 день до оплаты в 9:00 (если это аренда)
                        dateComponents1.year = components.year
                        dateComponents1.month = components.month
                        dateComponents1.day = (components.day ?? 0) - 1
                        dateComponents1.hour = 9
                        dateComponents1.minute = 0
              //          let text2 = "Дата оплаты " + x1 + "\nСумма: " + x3 + " руб.\n" + xName
                        
                        let text2 = xName + "\n" + "Дата оплаты ".loc() + x1 + "\n" + "Сумма: ".loc() + x3 + " р.".loc()  // так как функция одна и я использую не индивидуальный идентификатор - то это входные параметры должны отличаться между уведомлениями - иначе будет как одно вместо всех
                          
                        self.notificationFuture(text: text2, date1: dateComponents1, title: "Завтра: АРЕНДА".loc())
                 //       print("вызов - из аренды 1_______________________________________-")
                    
                            var dateComponents3 = DateComponents() // в день оплаты в 13:00 (если это аренда)
                            dateComponents3.year = components.year
                            dateComponents3.month = components.month
                            dateComponents3.day = (components.day ?? 0)
                            dateComponents3.hour = 13
                            dateComponents3.minute = 0
                        let text3 = xName + "\n" + "Дата оплаты ".loc() + x1 + "\n" + "Сумма: ".loc() + x3 + " руб.".loc()
                            self.notificationFuture(text: text3, date1: dateComponents3, title: "Сегодня: АРЕНДА".loc())
                     //       print("вызов - из аренды 2_______________________________________-")
                        }
                    
                    ///________________________________________________________________________________________
                   
                    if x2 == "ЖКХ".loc() { ///(если это жкх)
                        var dateComponents2 = DateComponents() // в день до оплаты в 9:01 (если это аренда)
                        dateComponents2.year = components.year
                        dateComponents2.month = components.month
                        dateComponents2.day = (components.day ?? 0)
                        dateComponents2.hour = 9
                        dateComponents2.minute = 0
                        let text2 = xName + "\n" + "Дата оплаты ".loc() + x1 + "\n" + "Сумма: ".loc() + x3 + " руб.".loc()

                        notificationFuture(text: text2, date1: dateComponents2, title: "Сегодня: ЖКХ".loc())
              //      print("вызов - из жкх 3_______________________________________-")
                        
                    }
                    
                    ///________________________________________________________________________________________

                    }
            }
        }
    }
    
    /// неплаченные события будущего
    func notificationFuture(text: String, date1: DateComponents, title: String) {
        print("вызов неоплаченны будущего")
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = text
        content.sound = UNNotificationSound.default
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: date1, repeats: false)
         
        let identifier = "\(text.hashValue)-\(date1.year ?? 0)-\(date1.month ?? 0)-\(date1.day ?? 0)"  // либо уникальный let identifier = UUID().uuidString
        
        let request = UNNotificationRequest(identifier: identifier, content: content, trigger: trigger)
        
        //  запрос в центр уведомлений
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Ошибка добавления уведомления: \(error.localizedDescription)")
            } else {
                print("Уведомление добавлено с идентификатором:" + "\(text.hashValue)-\(date1.year ?? 0)-\(date1.month ?? 0)-\(date1.day ?? 0)" + "\(identifier)")
            }
        }
    }


    
    /// Неоплаченные события прошлого
    func notificationLastAction() {
           let content = UNMutableNotificationContent()
           content.title = "Неоплаченные события".loc()
           content.body  = "У вас есть просроченные платежи!".loc()
           content.sound = UNNotificationSound.default
           
        // Получаем текущее время
        let calendar = Calendar.current
        let now = Date()
        
        // Устанавливаем дату и время для уведомления на 17:00 текущего дня
        var dateComponentsToday = calendar.dateComponents([.year, .month, .day], from: now)
        dateComponentsToday.hour = 8
        dateComponentsToday.minute = 00
        
        // Создаем триггер для уведомления на текущий день
        if calendar.date(from: dateComponentsToday) != nil {
            let triggerTodayNotification = UNCalendarNotificationTrigger(dateMatching: dateComponentsToday, repeats: false)
            let requestToday = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: triggerTodayNotification)
            
            // Добавляем запрос в центр уведомлений
            UNUserNotificationCenter.current().add(requestToday) { error in
                if let error = error {
                    print("Ошибка добавления уведомления на сегодня: \(error.localizedDescription)")
                }
            }
        }

        // Устанавливаем дату и время для уведомления на 16:00 следующего дня
        var dateComponentsTomorrow = calendar.dateComponents([.year, .month, .day], from: now)
        dateComponentsTomorrow.day! += 1 // Переход на следующий день
        dateComponentsTomorrow.hour = 11
        dateComponentsTomorrow.minute = 00
        
        // Создаем триггер для уведомления на следующий день
        if calendar.date(from: dateComponentsTomorrow) != nil {
            let triggerTomorrowNotification = UNCalendarNotificationTrigger(dateMatching: dateComponentsTomorrow, repeats: false)
            let requestTomorrow = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: triggerTomorrowNotification)
            
            // Добавляем запрос в центр уведомлений
            UNUserNotificationCenter.current().add(requestTomorrow) { error in
                if let error = error {
                    print("Ошибка добавления уведомления на завтра: \(error.localizedDescription)")
                }
            }
        }
       }
    
    
    
    
    
    
    
    
    
    
    
  
    
    
    
    }

//Уведомление добавлено с идентификатором:-4993467299455099850-2025-2-17-4993467299455099850-2025-2-17
//
//Уведомление добавлено с идентификатором:-4993467299455099850-2025-2-17-4993467299455099850-2025-2-17
//
//Уведомление добавлено с идентификатором:-2537746166599935917-2025-2-17-2537746166599935917-2025-2-17

