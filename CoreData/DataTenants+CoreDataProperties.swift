//
//  DataTenants+CoreDataProperties.swift
//  Empire
//
//  Created by Евгений Черников on 08.02.2025.
//
//

import Foundation
import CoreData

@objc(DataTenants)
public class DataTenants: NSManagedObject { }

extension DataTenants {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<DataTenants> {
        return NSFetchRequest<DataTenants>(entityName: "DataTenants")
    }

    @NSManaged public var numbObjectTen: String?
    @NSManaged public var surnameTen: String?
    @NSManaged public var nameTen: String?
    @NSManaged public var patronymicTen: String?
    @NSManaged public var telephone1Ten: String?
    @NSManaged public var telNameNumber2: String?
    @NSManaged public var telNumb2: String?
    @NSManaged public var depositTen: String?
    @NSManaged public var animalTen: String?
    @NSManaged public var contractNuber: String?
    @NSManaged public var date1Contract: String?
    @NSManaged public var date2Contract: String?
    @NSManaged public var rentSumm: String?
    @NSManaged public var paymentDateRent: String?
    @NSManaged public var noteTenant: String?
    @NSManaged public var controlInfoArray: [[String]]?
    @NSManaged public var noteControl: String?
}

extension DataTenants : Identifiable {
    
    //MARK: обновление данных
    func updateTenant(upnumbObjectTen   : String,
                      upsurnameTen      : String,
                      upnameTen         : String,
                      uppatronymicTen   : String,
                      uptelephone1Ten   : String,
                      uptelNameNumber2  : String,
                      uptelNumb2        : String,
                      updepositTen      : String,
                      upanimalTen       : String,
                      upcontractNuber   : String,
                      update1Contract   : String,
                      update2Contract   : String,
                      uprentSumm        : String,
                      uppaymentDateRent : String,
                      upnoteTenant      : String
                     // upcontrolInfoArray : [Data]
                         
    ){
        
        numbObjectTen =  upnumbObjectTen
        surnameTen = upsurnameTen
        nameTen = upnameTen
        patronymicTen = uppatronymicTen
        telephone1Ten = uptelephone1Ten
        telNameNumber2 = uptelNameNumber2
        telNumb2 = uptelNumb2
        depositTen = updepositTen
        animalTen = upanimalTen
        contractNuber = upcontractNuber
        date1Contract = update1Contract
        date2Contract = update2Contract
        rentSumm = uprentSumm
        paymentDateRent = uppaymentDateRent
        noteTenant = upnoteTenant
    //    controlInfoArray = upcontrolInfoArray
 
        try? managedObjectContext?.save()
    }
    
    
    //MARK: удаление данных всего обьекта сразу
    func deleteTenant(){
        managedObjectContext?.delete(self) // удалили обьект из контекста
        try? managedObjectContext?.save()  // сохранили контект в базу данных
    }
    
    
    
    
    //MARK: обновление данных массива контроля оплаты
    func updateTenantInfoArray( upcontrolInfoArray : [[String]]
                                
    ){
        controlInfoArray = upcontrolInfoArray
        try? managedObjectContext?.save()
    }
    
    //MARK: обновление данных
    func updateTenant2(upnumbObjectTen   : String,
                      upsurnameTen      : String,
                      upnameTen         : String,
                      uppatronymicTen   : String,
                      uptelephone1Ten   : String,
                      uptelNameNumber2  : String,
                      uptelNumb2        : String,
                      updepositTen      : String,
                      upanimalTen       : String,
                      upcontractNuber   : String,
                      update1Contract   : String,
                      update2Contract   : String,
                      uprentSumm        : String,
                      uppaymentDateRent : String,
                      upnoteTenant      : String,
                      upcontrolInfoArray : [[String]] // помни что это массив из массивов месяцев
                         
    ){
        
        numbObjectTen =  upnumbObjectTen
        surnameTen = upsurnameTen
        nameTen = upnameTen
        patronymicTen = uppatronymicTen
        telephone1Ten = uptelephone1Ten
        telNameNumber2 = uptelNameNumber2
        telNumb2 = uptelNumb2
        depositTen = updepositTen
        animalTen = upanimalTen
        contractNuber = upcontractNuber
        date1Contract = update1Contract
        date2Contract = update2Contract
        rentSumm = uprentSumm
        paymentDateRent = uppaymentDateRent
        noteTenant = upnoteTenant
        controlInfoArray = upcontrolInfoArray
 
        try? managedObjectContext?.save()
    }
    
    
    //MARK: обновление данных   заметки
    func updateTenant3(upnoteControl   : String
    ){
        noteControl =  upnoteControl
        try? managedObjectContext?.save()
    }
   
    
    
}
