//
//  DataObjects+CoreDataProperties.swift
//  Empire
//
//  Created by Евгений Черников on 07.02.2025.
//
//  DataObjects+CoreDataClass.swift



import Foundation
import CoreData

///ОБЪЕКТ

@objc(DataObjects)
public class DataObjects: NSManagedObject { }


extension DataObjects {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<DataObjects> {
        return NSFetchRequest<DataObjects>(entityName: "DataObjects")
    }                                                  

    @NSManaged public var numberObject: String?
    @NSManaged public var adressObject: String?
    @NSManaged public var floorObject: String?
    @NSManaged public var flatNumbObject: String?
    @NSManaged public var noteObject: String?
    @NSManaged public var photoObject: [Data]?

}

extension DataObjects : Identifiable {

    //MARK: обновление данных
    func updateAllObject(upnumberObject: String,
                         upadressObject: String,
                         upfloorObject: String,
                         upflatNumbObject: String,
                         upnoteObject: String,
                         upphotoObject: [Data]) {
        
        self.numberObject = upnumberObject
        self.adressObject = upadressObject
        self.floorObject = upfloorObject
        self.flatNumbObject = upflatNumbObject
        self.noteObject = upnoteObject
        self.photoObject = upphotoObject
        
        try? managedObjectContext?.save()
    }
    
    
    //MARK: удаление данных всего обьекта сразу
    func deleteObject(){
        managedObjectContext?.delete(self) // удалили обьект из контекста
        try? managedObjectContext?.save()  // сохранили контект в базу данных
    }
    
    
}
