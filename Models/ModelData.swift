//
//  ModelData.swift
//  Empire
//
//  Created by Евгений Черников on 08.02.2025.
//

import Foundation

class ModelData {
    
    private let manager = ManagerCoreData.shared
    
   
    //MARK: ФУНКЦИЯ ВЕРНЕТ МАССИВ ВСЕХ НАЗВАНИЙ ВСЕХ СУЩЕСТВУЮЩИХ ОБЬЕКТОВ
    func allNamesNumberObjects() -> [String] {
        var array = [String]()
        if manager.dataObjectM.count != 0{
            for i in 0...manager.dataObjectM.count - 1 {
                let numberObject = manager.dataObjectM[i].numberObject ?? ""
                array.append(numberObject)
            }
        }
        return array
    }
   
    
    //MARK: ВЕРНЕТ АДРЕСС ОБЬЕКТА ПО ИМЕНИ ЭТОГО ОБЬЕКТА
    func addressObject(nameObject: String) -> String? {
        var address = String()
        var floor = String()
        var flat = String()
        var rezalt = String()
        if manager.dataObjectM.count != 0{
            for i in 0...manager.dataObjectM.count - 1 {
                let numberObject = manager.dataObjectM[i].numberObject ?? ""
                if numberObject == nameObject {
                    address = manager.dataObjectM[i].adressObject ?? ""
                    floor = manager.dataObjectM[i].floorObject ?? ""
                    flat = manager.dataObjectM[i].flatNumbObject ?? ""
                    rezalt = "Адресс: ".loc() + address + "\n" + "Этаж: ".loc() + floor + ", № кв: ".loc() + flat
                } else {
                }
            }
        }
        return  rezalt
    }
    
    
    
    
    //функция принимает даты и выдает название мясяца 20.05.25
     func nameMonth(date: Int) -> String {
        
        let dateMonth1 = String(String(date).prefix(5))
        let  dateMonth2 = String(String(dateMonth1).suffix(3))
        
         
         
         
        switch dateMonth2 {
            
        case "1": return "Январь 01".loc() + "   2025"
        case "2": return "Февраль 02".loc() + "   2025"
        case "3": return "Март 03".loc() + "   2025"
        case "4": return "Апрель 04".loc() + "   2025"
        case "5": return "Май 05".loc() + "   2025"
        case "6": return "Июнь 06".loc() + "   2025"
        case "7": return "Июль 07".loc() + "   2025"
        case "8": return "Август 08".loc() + "   2025"
        case "9": return "Сентябрь 09".loc() + "   2025"
        case "10": return "Октябрь 10".loc() + "   2025"
        case "11": return "Ноябрь 11".loc() + "   2025"
        case "12": return "Декабрь 12".loc() + "   2025"
        default:   return "Укажите дату в формате: д.м.г \n при первом заселении арендатора".loc()
        }
        
    }
  
    //ФУНКЦИЯ ПРИНИМАЕТ ДАТУ С И ДАТУ ДО - ВОЗВРАщАЕТ МАССИВ В КОТОРОМ ХРАНЯТСЯ ЭЛЕМЕНТЫ СОДЕРЖАНИЯ КОНТРОЛЯ ОПЛАТЫ ПО МЕСЯЦАМ
    func calculateDateDifference(startDateString: String, endDateString: String) -> [[String]]? {
        ///подсчет числа месяцев дней и лет
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd.MM.yy"
        
        let startDate = dateFormatter.date(from: startDateString)
        let endDate = dateFormatter.date(from: endDateString)
        
        let dateDefilt1 = dateFormatter.date(from: "01.01.20")!
        let dateDefilt2 = dateFormatter.date(from: "01.02.20")!
        
        
 //       print("первое   ==  \(String(describing: startDate))  второе == \(String(describing: endDate))")
//        print("первое def 22   ==  \(String(describing: dateDefilt1))  второе def 22 == \(String(describing: dateDefilt2))")
        
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month, .day], from: startDate ?? dateDefilt1, to: endDate ?? dateDefilt2)
        
        var countMonht = components.month ?? 0 /// число месяцев
        if let years = components.year { countMonht += years * 12 }
        let arrayFinalOneMonth = ["","","","","","","","","","","","","","","",""]  /// образец одного месяца
        var arrayFinalMonths = [[String]]()
        if countMonht < 1 {
            countMonht = 1
             arrayFinalMonths = Array(repeating: arrayFinalOneMonth, count: countMonht) /// готовая болванка месяцев всех //// багггггггг
        } else {
             arrayFinalMonths = Array(repeating: arrayFinalOneMonth, count: countMonht) /// готовая болванка месяцев всех //// багггггггг
        }
        
        let countMonth = countMonht
        let startDateString = startDateString
        let dateMonth1 = String(startDateString.prefix(5))
        let dateMonth2 = Int(String(dateMonth1.suffix(2))) ?? 0
        var monthsArray: [Int] = []
        
        for i in 0..<countMonth {
            let month = (dateMonth2 + i - 1) % 12 + 1
            monthsArray.append(month)
        }
        
        var arrayNameMouth: [String] = Array(repeating: "", count: monthsArray.count)
        
       
        
        for i in 0..<monthsArray.count  {
            arrayNameMouth[i] = nameMonth(date: monthsArray[i]) /// тут баг когда пытаешься созранить арендатора с двумя одинаковыми датами  - то есть если нет месяцев = то вылетает на этом моменте
        }
        
        /// ХРАНИТ МАССИВ С МЕСЯЦАМИ
        if arrayFinalMonths.count > 1 {
            for i in 0...arrayFinalMonths.count - 1 {
                arrayFinalMonths[i][0] = arrayNameMouth[i]        // месяц
                arrayFinalMonths[i][1] = "не оплачено".loc()      // не оплачено аренда
                arrayFinalMonths[i][2] = "не оплачено".loc()      // не оплачено жкх
                arrayFinalMonths[i][3] = "не получены".loc()      // не получены - счетчики
                
                arrayFinalMonths[i][4] = "0"                // сумма аренды
                arrayFinalMonths[i][5] = ""                 // дата аренда
                
                arrayFinalMonths[i][6] = "0"                // сумма жкх
                arrayFinalMonths[i][7] = ""                 // дата жкх
                
                arrayFinalMonths[i][8] = "0"                // холод 1 (перв поле)
                arrayFinalMonths[i][9] = "0"                // хол 1 объем
                arrayFinalMonths[i][10] = "0"               // гор 1
                arrayFinalMonths[i][11] = "0"               // гор 1 объем
                arrayFinalMonths[i][12] = "0"               // хол 2
                arrayFinalMonths[i][13] = "0"               // хол 2 объем
                arrayFinalMonths[i][14] = "0"               // гор 2
                arrayFinalMonths[i][15] = "0"               // гор 2 объем
            }
     //       print("болванка 01 =  =  \(arrayFinalMonths)  ")
            
        } else  if arrayFinalMonths.count == 1 {
            for i in 0...arrayFinalMonths.count - 1 {
                arrayFinalMonths[i][0] = arrayNameMouth[i]        // месяц
                arrayFinalMonths[i][1] = "не оплачено".loc()      // не оплачено аренда
                arrayFinalMonths[i][2] = "не оплачено".loc()      // не оплачено жкх
                arrayFinalMonths[i][3] = "не получены".loc()      // не получены - счетчики
                
                arrayFinalMonths[i][4] = "0"                // сумма аренды
                arrayFinalMonths[i][5] = ""                 // дата аренда
                
                arrayFinalMonths[i][6] = "0"                // сумма жкх
                arrayFinalMonths[i][7] = ""                 // дата жкх
                
                arrayFinalMonths[i][8] = "0"                // холод 1 (перв поле)
                arrayFinalMonths[i][9] = "0"                // хол 1 объем
                arrayFinalMonths[i][10] = "0"               // гор 1
                arrayFinalMonths[i][11] = "0"               // гор 1 объем
                arrayFinalMonths[i][12] = "0"               // хол 2
                arrayFinalMonths[i][13] = "0"               // хол 2 объем
                arrayFinalMonths[i][14] = "0"               // гор 2
                arrayFinalMonths[i][15] = "0"               // гор 2 объем
            }
        //    print("болванка 02 =  =  \(arrayFinalMonths)  ")
       
        } else  if arrayFinalMonths.count < 1 {
           
                arrayFinalMonths = [["Дата некорректна", "не оплачено", "не оплачено", "не получены", "0", "", "0", "", "0", "0", "0", "0", "0", "0", "0", "0"]]
            
        //    print("болванка 03 =  =  \(arrayFinalMonths)  ")
        }
        
        
        
        
        return arrayFinalMonths
    }
    
    
    //ПРИНИМАЕТ МАССИВ С ИНФОЙ О АРЕНДАТОРЕ И ВСЕМИ ДАТАМИ - ВОЗВРАЩАЕТ АКТУАЛЬНУЮ ОЧЕРЕДНУЮ ДАТУ ОПЛАТЫ +( принимает индексы суммы и идекс кнопки "оплачено "" не оплачено" и индекс даты суммы )
    
    public func controlActionInformation(array: [[String]], indexSumm: Int, indexDate: Int, indexPayment: Int ) -> [String]{
        
        var arrayDate: [String] = []
        var arraySumm: [String] = []
        
        for i in 0...array.count - 1 {

            if array[i][indexPayment] == "не оплачено".loc() {
                arrayDate.append(array[i][indexDate])
                arraySumm.append(array[i][indexSumm])
            }
        }

        if arrayDate.count == 0 || arraySumm.count == 0{
            arrayDate.append("-")
            arraySumm.append("-")
        }
        
        // получаю текущую дату в данный момент
        let currentDate = Date()
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd.MM.yy HH"
        //let formattedDate = dateFormatter.string(from: currentDate)
  
        //моя дата очередной оплаты
        let myDate = String(arrayDate[0].prefix(8))
        var myDateFormat = Date()
        let dateString = myDate + " " + "14"  /// РАСЧЕТНЫЙ ЧАС ОПЛАТЫ 14:00
        let dateFormatter2 = DateFormatter()
        dateFormatter2.dateFormat = "dd.MM.yy HH"
        if let date = dateFormatter2.date(from: dateString) {
            myDateFormat = date
        } else {
            print("Ошибка: не удалось преобразовать строку в дату.")
        }
       // print("Преобразованная дата = \(myDateFormat)")
      
        //  разница между текущей датой и преобразованной датой
        let calendar = Calendar.current
        let components = calendar.dateComponents([.day, .hour, .minute], from: currentDate, to: myDateFormat)

        var day = 0
        var hour = 0
        var minute = 0
        
        if let days = components.day, let _ = components.hour, let minutes = components.minute {
   //        print("Разница: \(days) дней, \(hours) часов, \(minutes) минут.")
             day = days
            let currentHour = Calendar.current.component(.hour, from: Date())
             hour =  24 - currentHour
             minute = minutes
        } else {
            print("Ошибка: не удалось вычислить разницу между датами.")
        }
        //2025-02-26
        let formatter = DateFormatter()
        formatter.dateFormat = "dd"
        let dateString2 = formatter.string(from: myDateFormat)

        print("_______________________________________________\([myDate, arraySumm[0], String(day), String(hour), String(minute), dateString2  ])")

        return [myDate, arraySumm[0], String(day), String(hour), String(minute), dateString2  ]
    
        ///  ДАТА ПЛАТЫ     СУММА                ОСТ ДНЕЙ                ЧАСОВ                           МИНУТ
    }
    
    
    func currentDate() -> [Int] {
        let currentDate = Date()
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MM" // Устанавливаем формат для месяца

        // Получаем текущий месяц
        let formattedCurrentMonth = dateFormatter.string(from: currentDate)

        // Получаем предыдущий месяц
        let previousMonthDate = Calendar.current.date(byAdding: .month, value: -1, to: currentDate)!
        let formattedPreviousMonth = dateFormatter.string(from: previousMonthDate)

        // Получаем следующий месяц
        let nextMonthDate = Calendar.current.date(byAdding: .month, value: 1, to: currentDate)!
        let formattedNextMonth = dateFormatter.string(from: nextMonthDate)

        // Выводим результаты
//        print("Текущий месяц: \(formattedCurrentMonth)")
//        print("Предыдущий месяц: \(formattedPreviousMonth)")
//        print("Следующий месяц: \(formattedNextMonth)")

        var arrayFinal : [Int] = []
        
        let revious = Int(formattedPreviousMonth) ?? 01
        let current = Int(formattedCurrentMonth) ?? 01
        let next = Int(formattedNextMonth) ?? 01

        arrayFinal.append(revious)
        arrayFinal.append(current)
        arrayFinal.append(next)
 
    //    print("ты погляди = \(arrayFinal)")
        
        return  arrayFinal // не меньше трех значений формата [2,3,6]
    }
    
    
    
    /// функция возвращает массив типа [2,7,7,7,5]
    func linesArrayForCalebdar() -> [Int] {
        // Получаем текущую дату
        let currentDate = Date()
        let calendar = Calendar.current
        
        // Получаем текущий месяц и год
        let currentMonth = calendar.component(.month, from: currentDate)
        let currentYear = calendar.component(.year, from: currentDate)
        
        // Получаем количество дней в текущем месяце
        let daysInCurrentMonth = calendar.range(of: .day, in: .month, for: currentDate)?.count ?? 0
        
        // Получаем следующий месяц и год
        let nextMonthDate = calendar.date(byAdding: .month, value: 1, to: currentDate)!
        _ = calendar.range(of: .day, in: .month, for: nextMonthDate)?.count ?? 0
        
        // Получаем названия месяцев на русском языке
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "ru_RU") // Устанавливаем локализацию на русский
        dateFormatter.dateFormat = "MMMM" // Формат для полного названия месяца
        
  //      let currentMonthName = dateFormatter.string(from: currentDate)
   //     let nextMonthName = dateFormatter.string(from: nextMonthDate)
        
        // Получаем первый день текущего месяца
        let firstDayOfCurrentMonth = calendar.date(from: DateComponents(year: currentYear, month: currentMonth, day: 1))!
        let weekdayIndexCurrent = calendar.component(.weekday, from: firstDayOfCurrentMonth)
        
        // Получаем первый день следующего месяца
        let firstDayOfNextMonth = calendar.date(from: DateComponents(year: currentYear, month: currentMonth + 1, day: 1))!
        let weekdayIndexNext = calendar.component(.weekday, from: firstDayOfNextMonth)
        
        let weekdays = ["Воскресенье".loc(), "Понедельник".loc(), "Вторник".loc(), "Среда".loc(), "Четверг".loc(), "Пятница".loc(), "Суббота".loc()]
        let firstDayNameCurrent = weekdays[weekdayIndexCurrent - 1] // Индекс смещен на 1
        _ = weekdays[weekdayIndexNext - 1] // Индекс смещен на 1
        
        // Выводим результаты
        //      print("Текущий месяц: \(currentMonthName), количество дней: \(daysInCurrentMonth), первый день: \(firstDayNameCurrent)")
        //     print("Следующий месяц: \(nextMonthName), количество дней: \(daysInNextMonth), первый день: \(firstDayNameNext)")
        
        var array = [0,7,7,7,0,   0]
        
        switch  firstDayNameCurrent {
        case "Понедельник".loc(): array[0] = 7
        case "Вторник".loc():     array[0] = 6
        case "Среда".loc():       array[0] = 5
        case "Четверг".loc():     array[0] = 4
        case "Пятница".loc():     array[0] = 3
        case "Суббота".loc():     array[0] = 2
        case "Воскресенье".loc(): array[0] = 1
        default: array[0] = 7
        }
        
        switch daysInCurrentMonth {
        case 31: array[4] = 31 - array.reduce(0, +)
        case 30: array[4] = 30 - array.reduce(0, +)
        case 29: array[4] = 29 - array.reduce(0, +)
        case 28: array[4] = 28 - array.reduce(0, +)
        default: array[4] = 28 - array.reduce(0, +)
        }
        
//        if firstDayNameCurrent == "Суббота".loc() && daysInCurrentMonth == 30 {
//            array[5] = 0
//        }
//        if firstDayNameCurrent == "Суббота".loc() && daysInCurrentMonth == 31 {
//            array[5] = 1
//        }
//        if firstDayNameCurrent == "Воскресенье".loc() && daysInCurrentMonth == 30 {
//            array[5] = 1
//        }
//        if firstDayNameCurrent == "Воскресенье".loc() && daysInCurrentMonth == 31 {
//            array[5] = 2
//        }
    
    //    print("exit проверка =  \(array)" )   //exit =  [2, 7, 7, 7, 8, 0]
        array[5] = 2
        return array //это только текущий месяц
    }

    
    ///ФОРМИРУЕТ ТЕКУЩИЙ МАССИВ  ДЛЯ ДНЕЙ КАЛЕНДАРЯ ТЕКУЩЕГО МЕСЯЦА
    func createdDaysOfMonth2(year: Int, month: Int) -> [String] {
        // Получаем количество дней в месяце
        let calendar = Calendar.current
        let daysInMonth = calendar.range(of: .day, in: .month, for: calendar.date(from: DateComponents(year: year, month: month))!)!.count
        
        // Получаем первый день месяца
        let firstDayOfMonth = calendar.date(from: DateComponents(year: year, month: month, day: 1))!
        let weekdayIndex = calendar.component(.weekday, from: firstDayOfMonth) // 1 = воскресенье, 2 = понедельник, ..., 7 = суббота
        
        // Создаем базовый массив для календаря
        var baseArray = Array(repeating: "", count: 42) // 6 строк по 7 дней (максимум)
        
        // Заполняем базовый массив пробелами перед первым днем месяца
        let startIndex = (weekdayIndex + 5) % 7 // Преобразуем индекс, чтобы понедельник был первым
        for i in 0..<startIndex {
            baseArray[i] = ""
        }
        // Заполняем дни месяца
        for day in 1...daysInMonth {
            baseArray[startIndex + day - 1] = "\(day)"
        }
        
        // Заполняем оставшиеся ячейки пустыми значениями или символами
        for i in (startIndex + daysInMonth)..<baseArray.count {
            baseArray[i] = ""
        }
        
  //     print("Календарь для \(year) года, месяц \(month): \(baseArray)")
        return baseArray
    }
    
    ///ФОРМИРУЕТ МАССИВ ТЕКУЩИЙ ГОД - ТЕКУЩИЙ МЕСЯЦ + Предыдущий + Следующий
    func currentDate2() -> [Int] {
        let currentDate = Date()
        let calendar = Calendar.current

        // Получаем текущий месяц и год
        let currentMonth = calendar.component(.month, from: currentDate)
        let currentYear = calendar.component(.year, from: currentDate)

        // Получаем предыдущий месяц
        let previousMonthDate = calendar.date(byAdding: .month, value: -1, to: currentDate)!
        let previousMonth = calendar.component(.month, from: previousMonthDate)
        let previousYear = calendar.component(.year, from: previousMonthDate)

        // Получаем следующий месяц
        let nextMonthDate = calendar.date(byAdding: .month, value: 1, to: currentDate)!
        let nextMonth = calendar.component(.month, from: nextMonthDate)
        let nextYear = calendar.component(.year, from: nextMonthDate)

        // Выводим результаты
//        print("Текущий месяц: \(currentMonth), Текущий год: \(currentYear)")
//        print("Предыдущий месяц: \(previousMonth), Предыдущий год: \(previousYear)")
//        print("Следующий месяц: \(nextMonth), Следующий год: \(nextYear)")
        return [currentYear , currentMonth, previousYear, previousMonth,  nextYear , nextMonth]
    }
    
    
    
    /// ДОБАВЛЯЕТ В  МАССИВ ТЕКУЩЕГО МЕСЯЦА ОТМЕТКИ ОБ АРЕНДЕ ИЛИ ОПЛАТЕ
    func generateArrayWithMarksPayRentComun(arrayMonth: [String]) -> [[String]] { // принимает базовый массив дней месяца
        
        var arrayAllDayPaymentRENT = [(String, String)]()
        var arrayAllDayPaymentCOMUN = [(String, String)]()
        manager.fetchAllObject()
        manager.fetchAllTennants()
        if  manager.dataTenantM.count != 0 {
           
            for i in 0..<manager.dataTenantM.count {
                for j in 0..<(manager.dataTenantM[i].controlInfoArray?.count ?? 1 )  {  /// бывает вылетает на этом моменте просто так при запуске
                    
                    let x = manager.dataTenantM[i].controlInfoArray?[j][5] ?? ""
                    let y = manager.dataTenantM[i].controlInfoArray?[j][7] ?? ""
                    
                    let x2 = manager.dataTenantM[i].controlInfoArray?[j][1] ?? ""
                    let y2 = manager.dataTenantM[i].controlInfoArray?[j][2] ?? ""
                    
                    if x2 == "не оплачено".loc() {
                        arrayAllDayPaymentRENT.append((x,"A".loc()))
                    }
                    if y2 == "не оплачено".loc() {
                        arrayAllDayPaymentCOMUN.append((y,"жкх".loc())) // "жкх"
                    }
                }
            }
        } else {
            print("manager.dataTenantM.count равно нулю!!!!!!")
        }
        
        
        /// ПОЛУЧЕНИЕ ДАТ ---------------------------------------------------------------------------
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MM.yy" // Устанавливаем формат для месяца и года

        // Получаем текущую дату в нужном формате
        let currentDate = dateFormatter.string(from: Date())

        // Получаем предыдущий месяц
        let previousMonthDate = Calendar.current.date(byAdding: .month, value: -1, to: Date())!
        let formattedPreviousMonth = dateFormatter.string(from: previousMonthDate)

        // Получаем следующий месяц
        let nextMonthDate = Calendar.current.date(byAdding: .month, value: 1, to: Date())!
        let formattedNextMonth = dateFormatter.string(from: nextMonthDate)

        // Выводим результаты
//        print("Текущий месяц: \(currentDate)")
//        print("Предыдущий месяц: \(formattedPreviousMonth)")
//        print("Следующий месяц: \(formattedNextMonth)")
        /// ---------------------------------------------------------

//        print("первый \(arrayAllDayPaymentRENT)")
//        print("второй \(arrayAllDayPaymentCOMUN)")
//        
        let newRentCommunArray = arrayAllDayPaymentRENT + arrayAllDayPaymentCOMUN
        print("массив из двух массивов  \(newRentCommunArray)")
    //    print("прихшел масссив = \(arrayMonth)")   // ["", "", "", "", "", "1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "26", "27", "28", "", "", "", "", "", "", "", "", ""]
        ///---------------------------------------------------------------------------------------------

        var arrayCurrentMonth: [(String, String)] = []
        var arrayPriviousMonth: [(String, String)] = []
        var arrayNextMonth: [(String, String)] = []
        
        for i in 0..<newRentCommunArray.count {
            let x = newRentCommunArray[i].0.suffix(5)
            let x2 = newRentCommunArray[i].0.prefix(2)
            
            if x == currentDate {
                arrayCurrentMonth.append((String(x2),newRentCommunArray[i].1 ))
            }
            
            if x == formattedPreviousMonth {
                arrayPriviousMonth.append((String(x2),newRentCommunArray[i].1 ))
            }
            
            if x == formattedNextMonth {
                arrayNextMonth.append((String(x2),newRentCommunArray[i].1 ))
            }
        }
        
//        print("массив где даты только для текущего месяца = \(arrayCurrentMonth)")
//        print("массив где даты только для предыдущ месяца = \(arrayPriviousMonth)")
//        print("массив где даты только для след месяца = \(arrayNextMonth)")
//        
        arrayCurrentMonth   =  sortTwoArray(array: arrayCurrentMonth)
        arrayPriviousMonth  = sortTwoArray(array: arrayPriviousMonth)
        arrayNextMonth      = sortTwoArray(array: arrayNextMonth)
        
      //  print("массив где даты только для след месяца = \(arrayNextMonth)")

    var finalCurrent = arrayMonth
        for i in 0..<finalCurrent.count {
            for j in 0..<arrayCurrentMonth.count {
                
                var t = ""
                let r = Int(finalCurrent[i]) ?? 0
                if r < 10 {
                    t = "0" + finalCurrent[i]
                } else {
                    t = finalCurrent[i]
                }
               
                
                if t  == arrayCurrentMonth[j].0 {
                   
                    finalCurrent[i] = finalCurrent[i] + "\n" + arrayCurrentMonth[j].1
                }
            }
        }
        
        
        var finalPrevious = arrayMonth
            for i in 0..<finalPrevious.count {
                for j in 0..<arrayPriviousMonth.count {
                    
                    var t = ""
                    let r = Int(finalPrevious[i]) ?? 0
                    if r < 10 {
                        t = "0" + finalPrevious[i]
                    } else {
                        t = finalPrevious[i]
                    }
                   
                    
                    if t  == arrayPriviousMonth[j].0 {
                       
                        finalPrevious[i] = finalPrevious[i] + "\n" + arrayPriviousMonth[j].1
                    }
                }
            }
        
        var finalNext = arrayMonth
            for i in 0..<finalNext.count {
                for j in 0..<arrayNextMonth.count {
                    
                    var t = ""
                    let r = Int(finalNext[i]) ?? 0
                    if r < 10 {
                        t = "0" + finalNext[i]
                    } else {
                        t = finalNext[i]
                    }
                   
                    
                    if t  == arrayNextMonth[j].0 {
                       
                        finalNext[i] = finalNext[i] + "\n" + arrayNextMonth[j].1
                    }
                }
            }
        let rezaltArray = [finalPrevious, finalCurrent, finalNext]
        
     //   print("итоговый массив дней календаря = \(rezaltArray)")
        return rezaltArray
    }
    
    
    ///ДОБАВЛЯЮ В МАССИВ С ДАННЫМИ МЕСЯЦА ИНФУ (ЕСЛИ В ОДИН ДЕНЬ ДВЕ ОПЛАТЫ ТО ДОБАВИТСЯ + К БУКВЕ А)
    private func sortTwoArray(array: [(String, String)]) -> [(String, String)] {
        var resultDict: [String: String] = [:]
   
        for (key, value) in array {
            if let existingValue = resultDict[key] {
                // Если ключ уже существует, добавляем новое значение
                var xxx = value
                if xxx == "жкх" { xxx = "+" }
                resultDict[key] = existingValue  + "+"
            } else {
                // Если ключа нет, добавляем новую пару
                resultDict[key] = value
            }
        }
        
        let resultArray: [(String, String)] = resultDict.map { ($0.key, $0.value) }
     //   print("результат сгруппированный по месяцам = \(resultArray)")
        return resultArray
    }
}

