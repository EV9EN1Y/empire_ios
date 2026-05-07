//
//  ManagerCoreData.swift
//  Empire
//
//  Created by Евгений Черников on 07.02.2025.
//

import Foundation
import UIKit
import CoreData

// MARK: CRUD -  CREATED     READ    UPDATE    DELETE
class ManagerCoreData: NSObject {
    
    static let shared = ManagerCoreData() // сингл тон
    var managedObjectContext: NSManagedObjectContext?
    
    ///ОБЪЕКТ
    var dataObjectM = [DataObjects]()
    
    ///АРЕНДАТОР
    var dataTenantM = [DataTenants]()
    
 
    
    
    
    private override init() {
        super.init()
        DispatchQueue.main.async {
            self.fetchAllObject()
            self.fetchAllTennants()
        }
    }
    
    
    // MARK: - Core Data stack

    lazy var persistentContainer: NSPersistentContainer = { /// глобальная память - хранит объекты (медленно)
        let container = NSPersistentContainer(name: "EmpireCoreData")
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        return container
    }()

    // MARK: - Core Data Saving support

    func saveContext () {  /// слепок контейнера который быстро работает
        let context = persistentContainer.viewContext
        if context.hasChanges { // если были изменения
            do {
                try context.save()  // то сохранить (попытаться)
            } catch {
                let nserror = error as NSError
                fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
            }
        }
    }

    ///ОБЪЕКТ
    //MARK: получить все объекты
    func fetchAllObject(){
        let req = DataObjects.fetchRequest() // получил данные
        //если есть заметки - try? - блок псле трай может выдать ошибку - это есть {обрабтка ошибки}
        do {
               let dataObj = try persistentContainer.viewContext.fetch(req)
               self.dataObjectM = dataObj
           } catch {
               print("Ошибка: \(error)")
           }

    }
    
    ///ОБЪЕКТ
    //MARK: записать данные объекта
    func addNewObject(newNumberObject: String,
                        newAdressObject: String,
                        newFloorObject: String,
                        newFlatNumbObject: String,
                        newNoteObject: String,
                        newPhotoObject: [Data]
                        
    ) {
        let obj = DataObjects(context: persistentContainer.viewContext)
        
        obj.numberObject = newNumberObject
        obj.adressObject = newAdressObject
        obj.floorObject = newFloorObject
        obj.flatNumbObject = newFlatNumbObject
        obj.noteObject = newNoteObject
        obj.photoObject = newPhotoObject
      
        saveContext()
        fetchAllObject()
    }

    
    ///АРЕНДАТОР
    //MARK: получить всех арендаторов
    func fetchAllTennants(){
        let req = DataTenants.fetchRequest() // получил данные
        do {
               let dataTen = try persistentContainer.viewContext.fetch(req)
               self.dataTenantM = dataTen
           } catch {
               print("Ошибка: \(error)")
           }

    }
    
    
    ///АРЕНДАТОР
    //MARK: записать все данные арендатора
    func addNewTenant(newnumbObjectTen: String,
                      newsurnameTen: String,
                      newnameTen: String,
                      newpatronymicTen: String,
                      newtelephone1Ten: String,
                      newtelephone2Ten: String,
                      newtelNumb2: String,
                      newdepositTen: String,
                      newanimalTen: String,
                      newcontractNuber: String,
                      newdate1Contract: String,
                      newdate2Contract: String,
                      newrentSumm: String,
                      newpaymentDateRent: String,
                      newnoteTen: String,
                      newcontrolInfoArray : [[String]],
                      newnoteControl: String
                        
                        
    ) {
        let ten = DataTenants(context: persistentContainer.viewContext)
        
        ten.numbObjectTen = newnumbObjectTen
        ten.surnameTen = newsurnameTen
        ten.nameTen = newnameTen
        ten.patronymicTen = newpatronymicTen
        ten.telephone1Ten = newtelephone1Ten
        ten.telNameNumber2 = newtelephone2Ten
        ten.telNumb2 = newtelNumb2
        ten.depositTen = newdepositTen
        ten.animalTen = newanimalTen
        ten.contractNuber = newcontractNuber
        ten.date1Contract = newdate1Contract
        ten.date2Contract = newdate2Contract
        ten.rentSumm = newrentSumm
        ten.paymentDateRent = newpaymentDateRent
        ten.noteTenant = newnoteTen
        ten.controlInfoArray = newcontrolInfoArray
        ten.noteControl = newnoteControl
        
        saveContext()
        fetchAllTennants()
    }
    
    //MARK: записать все данные арендатора БЕЗ МАССИВА ИНФО
    func addNewTenant2(newnumbObjectTen: String,
                      newsurnameTen: String,
                      newnameTen: String,
                      newpatronymicTen: String,
                      newtelephone1Ten: String,
                      newtelephone2Ten: String,
                      newtelNumb2: String,
                      newdepositTen: String,
                      newanimalTen: String,
                      newcontractNuber: String,
                      newdate1Contract: String,
                      newdate2Contract: String,
                      newrentSumm: String,
                      newpaymentDateRent: String,
                      newnoteTen: String,
                      newnoteControl: String
                        
                        
    ) {
        let ten = DataTenants(context: persistentContainer.viewContext)
        
        ten.numbObjectTen = newnumbObjectTen
        ten.surnameTen = newsurnameTen
        ten.nameTen = newnameTen
        ten.patronymicTen = newpatronymicTen
        ten.telephone1Ten = newtelephone1Ten
        ten.telNameNumber2 = newtelephone2Ten
        ten.telNumb2 = newtelNumb2
        ten.depositTen = newdepositTen
        ten.animalTen = newanimalTen
        ten.contractNuber = newcontractNuber
        ten.date1Contract = newdate1Contract
        ten.date2Contract = newdate2Contract
        ten.rentSumm = newrentSumm
        ten.paymentDateRent = newpaymentDateRent
        ten.noteTenant = newnoteTen

        ten.noteControl = newnoteControl
        
        saveContext()
        fetchAllTennants()
    }
    
    
}

