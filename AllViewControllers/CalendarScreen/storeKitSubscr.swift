//
//  storeKitSubscr.swift
//  
//
//  Created by Евгений Черников on 03.03.2025.
//








/*
import StoreKit

class SubscriptionManager: NSObject, SKProductsRequestDelegate, SKPaymentTransactionObserver {
    // Singleton для доступа к SubscriptionManager из других частей приложения
    static let shared = SubscriptionManager()
    
    // Массив для хранения загруженных продуктов
     var products: [SKProduct] = []
    
    var activeSubscriptions: [String] = []
    
    var allInfoSubcribe: [[String]] = []
    
    override init() {
          super.init()
          SKPaymentQueue.default().add(self) // Устанавливаем делегат
      }
    deinit {
            SKPaymentQueue.default().remove(self) // Удаляем делегат при деинициализации
        }

     

    
    /// Функция для получения продуктов из App Store
    func fetchProducts() {
        // Установите идентификаторы продуктов, которые вы создали в App Store Connect
        let productIdentifiers: Set<String> = ["year_subscribe_01", "monthSubscribe01"]
        
        // Создайте запрос на получение продуктов
        let productsRequest = SKProductsRequest(productIdentifiers: productIdentifiers)
        
        // Установите делегата для обработки ответа
        productsRequest.delegate = self
        
        // Запустите запрос
        productsRequest.start()
    }
    
    
    /// Делегат, который вызывается, когда запрос на продукты завершен
    func productsRequest(_ request: SKProductsRequest, didReceive response: SKProductsResponse) {
        // Сохраните полученные продукты в массив
        products = response.products
        
        // Обновите UI или выполните другие действия с полученными продуктами
        // Например, можно перезагрузить таблицу или обновить интерфейс
    }
    
    
    
    /// Функция для покупки выбранного продукта
    func purchase(product: SKProduct) {
        // Создайте платеж для выбранного продукта
        let payment = SKPayment(product: product)
        
        // Добавьте платеж в очередь платежей
        SKPaymentQueue.default().add(payment)
    }
    
    
    
    
    /// Делегат, который вызывается при обновлении транзакций
    func paymentQueue(_ queue: SKPaymentQueue, updatedTransactions transactions: [SKPaymentTransaction]) {
           for transaction in transactions {
               switch transaction.transactionState {
               case .purchased:
                   print("+++++ успешная покупка")
                   if let product = products.first(where: { $0.productIdentifier == transaction.payment.productIdentifier }) {
                       activeSubscriptions.append(product.productIdentifier) // Сохраняем идентификатор подписки
                       let x1 = String(product.localizedTitle)
                       let x2 = String(product.localizedDescription)
                       let x3 = String(product.price.stringValue)
                       let x4 = String(product.priceLocale.currencyCode ?? "")
                       let x5 = String(product.productIdentifier )
                      
                       let ar11: [String] = [x1, x2, x3, x4, x5]
                       
                       self.allInfoSubcribe.append(ar11)

                   }
                   SKPaymentQueue.default().finishTransaction(transaction)
               case .failed:
                   print("+++++ ошибка покупки")
                   SKPaymentQueue.default().finishTransaction(transaction)
               case .restored:
                   print("++_+ восстановление покупки")
                   if !activeSubscriptions.contains(transaction.payment.productIdentifier) {
                       if let product = products.first(where: { $0.productIdentifier == transaction.payment.productIdentifier }) {
                           activeSubscriptions.append(product.productIdentifier) // Сохраняем идентификатор подписки
                           let x1 = String(product.localizedTitle)
                           let x2 = String(product.localizedDescription)
                           let x3 = String(product.price.stringValue)
                           let x4 = String(product.priceLocale.currencyCode ?? "")
                           let x5 = String(product.productIdentifier )
                           
                         let dateEnd =  handleRestoredTransaction(transaction: transaction) // дата окончания подписки
                           print("++дата окончания подписки \(dateEnd)")
                           
                           let ar22: [String] = [x1, x2, x3, x4, x5, dateEnd]
                           self.allInfoSubcribe.append(ar22)
                       }
                   }
                   print("+++++ Обработка восстановления подписки")
                   SKPaymentQueue.default().finishTransaction(transaction)
               default:
                   break
               }
           }
       }

  
    /// Показ текущих подписок на которые подписан пользователь
    func getCurrentSubscriptions() -> [String] {
           return activeSubscriptions // Возвращает массив идентификаторов активных подписок
       }

 
    func getReceipt() -> Data? {
        guard let appStoreReceiptURL = Bundle.main.appStoreReceiptURL else {
            return nil
        }
        do {
            let receiptData = try Data(contentsOf: appStoreReceiptURL)
            return receiptData
        } catch {
            print("Ошибка получения чека: \(error)")
            return nil
        }
    }
    
    func validateReceipt(receiptData: Data, completion: @escaping (Bool, [String: Any]?) -> Void) {
        let receiptString = receiptData.base64EncodedString()
        let requestData: [String: Any] = ["receipt-data": receiptString]
        
        guard let url = URL(string: "https://sandbox.itunes.apple.com/verifyReceipt") else {
            completion(false, nil)
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: requestData, options: [])
        } catch {
            print("Ошибка сериализации JSON: \(error)")
            completion(false, nil)
            return
        }
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                print("Ошибка запроса: \(error)")
                completion(false, nil)
                return
            }
            
            guard let data = data else {
                completion(false, nil)
                return
            }
            
            do {
                if let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                    completion(true, json)
                } else {
                    completion(false, nil)
                }
            } catch {
                print("Ошибка парсинга JSON: \(error)")
                completion(false, nil)
            }
        }
        
        task.resume()
    }
    
    func handleRestoredTransaction(transaction: SKPaymentTransaction) -> String {
        var v = ""
        if let receiptData = getReceipt() {
            validateReceipt(receiptData: receiptData) { success, response in
                if success, let response = response {
                    if let latestReceiptInfo = response["latest_receipt_info"] as? [[String: Any]] {
                        for subscription in latestReceiptInfo {
                            if let expirationDate = subscription["expires_date"] as? String {
                                v = expirationDate
                                print("Дата окончания подписки: \(expirationDate)")
                                // Здесь вы можете сохранить дату окончания подписки или выполнить другие действия
                            }
                        }
                    }
                } else {
                    print("Ошибка валидации чека")
                }
            }
        }
        return v
    }
    

    
}

//// Пример использования в вашем контроллере


*/
