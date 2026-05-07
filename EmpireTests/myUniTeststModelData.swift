//
//  myUniTeststModelData.swift
//  EmpireTests
//
//  Created by Евгений Черников on 28.02.2025.
//

import XCTest
@testable import Empire

final class myUniTeststModelData: XCTestCase {

    var sut: ModelData!
    
    override func setUpWithError() throws {
        sut = ModelData()
    }
 
    
    //MARK: nameMonth
    func testNameMonth1() {
        let date = 1
       let x = sut.nameMonth(date: date)
        
        XCTAssertEqual(x, "Январь 01")
    }
    
    func testNameMonth2() {
        let date = 01
       let x = sut.nameMonth(date: date)
        
        XCTAssertEqual(x, "Январь 01")
    }
    
    func testNameMonth3() {
        let date = 20
       let x = sut.nameMonth(date: date)
        
        XCTAssertEqual(x, "Укажите дату в формате: д.м.г \n при первом заселении арендатора")
    }
    
    
    //MARK: nameMonth
    func testcalculateDateDifference(){
        let startDate = "02.04.25"
        let endDate =   "02.01.25"
        let x = sut.calculateDateDifference(startDateString: startDate, endDateString: endDate)
        XCTAssertEqual(x, [["Апрель 04", "не оплачено", "не оплачено", "не получены", "0", "", "0", "", "0", "0", "0", "0", "0", "0", "0", "0"]])
        
    }
    
    func testcalculateDateDifference2(){
        let startDate = "02.01.25"
        let endDate =   "02.02.25"
        let x = sut.calculateDateDifference(startDateString: startDate, endDateString: endDate)
        XCTAssertEqual(x, [["Январь 01", "не оплачено", "не оплачено", "не получены", "0", "", "0", "", "0", "0", "0", "0", "0", "0", "0", "0"]])
        
    }
    
    
    //MARK: controlActionInformation
    func testControlActionInformation(){
        let arrayEnter =  [["Январь 01", "не оплачено", "не оплачено", "не получены", "0", "", "0", "", "0", "0", "0", "0", "0", "0", "0", "0"]]
                         ///  месяц             аренда                  жку                   счетчики
        let x = sut.controlActionInformation(array: arrayEnter, indexSumm: 4, indexDate: 5, indexPayment: 1)
        
        /// НОМЕРА ИНДЕКСОВ ПО МАССИВУ arrayFinalMonths
        //    arrayFinalMonths[i][1] = "не оплачено"      // не оплачено аренда
        //    arrayFinalMonths[i][2] = "не оплачено"      // не оплачено жкх
        
        //    arrayFinalMonths[i][4] = "0"                // сумма аренды
        //    arrayFinalMonths[i][5] = ""                 // дата аренда
        
        //    arrayFinalMonths[i][6] = "0"                // сумма жкх
        //    arrayFinalMonths[i][7] = ""                 // дата жкх
   
        //     [myDate,       arraySumm[0],      String(day),      String(hour),      String(minute),      dateString2  ]
      ///   ДАТА ПЛАТЫ            СУММА                  ОСТ ДНЕЙ                  ЧАСОВ                        МИНУТ                   тек день месяца
        let ar = ["", "0", "0", "24", "0", "01"]
        XCTAssertEqual(x[1], ar[1])
        XCTAssertEqual(x[2], ar[2])
    }
    
    func testControlActionInformation2(){
        let arrayEnter =  [["Январь 01", "не оплачено", "не оплачено", "не получены", "555", "", "0", "", "0", "0", "0", "0", "0", "0", "0", "0"]]
    
        let x = sut.controlActionInformation(array: arrayEnter, indexSumm: 4, indexDate: 5, indexPayment: 1)
     
        let ar = ["", "555", "0", "24", "0", "01"]
        XCTAssertEqual(x[1], ar[1])
        XCTAssertEqual(x[2], ar[2])
    }
    
    
    
    //MARK:  createdDaysOfMonth2
    func testcreatedDaysOfMonth22(){
        let year: Int = 2025
        let month: Int = 2
        
        let x = sut.createdDaysOfMonth2(year: year, month: month)
                        // пн   вт  ср  чт  пт  сб   вс
        XCTAssertEqual(x, [ "",  "",   "",   "",   "",   "1",  "2",
                           "3",  "4",  "5",  "6",  "7",  "8",  "9",
                           "10", "11", "12", "13", "14", "15", "16",
                           "17", "18", "19", "20", "21", "22", "23",
                           "24", "25", "26", "27", "28", "",   "",
                           "",   "",   "",   "",   "",   "",   ""])
    }
    
    func testcreatedDaysOfMonth222(){
        let year: Int = 2026
        let month: Int = 2
        
        let x = sut.createdDaysOfMonth2(year: year, month: month)
                        //  пн   вт    ср    чт    пт    сб   вс
        XCTAssertEqual(x, [ "",  "",   "",   "",   "",   "",  "1",
                           "2",  "3",  "4",  "5",  "6",  "7",  "8",
                           "9", "10", "11", "12", "13", "14", "15",
                           "16", "17", "18", "19", "20", "21", "22",
                           "23", "24", "25", "26", "27", "28",   "",
                           "",   "",   "",   "",   "",   "",   ""])
    }
  
    func testcreatedDaysOfMonth2222(){
        let year: Int = 2027
        let month: Int = 3
        
        let x = sut.createdDaysOfMonth2(year: year, month: month)
                        //  пн   вт    ср    чт    пт    сб   вс
        XCTAssertEqual(x, [ "1",  "2",   "3",   "4",   "5",   "6",  "7",
                           "8",  "9",  "10",  "11",  "12",  "13",  "14",
                           "15", "16", "17", "18", "19", "20", "21",
                           "22", "23", "24", "25", "26", "27", "28",
                           "29", "30", "31", "", "", "",   "",
                           "",   "",   "",   "",   "",   "",   ""])
    }
}
