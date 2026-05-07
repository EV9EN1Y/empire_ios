//  PurchaseManager.swift
//  Step6
//
//  Created by Josh Holtz on 9/19/22.
//

import Foundation
import StoreKit
import Observation

@MainActor
class PurchaseManager: BaseViewController, ObservableObject {

    private let productIds = ["year_subscribe_01", "monthSubscribe01"]

    @Published
    private(set) var products: [Product] = []
    @Published
    private(set) var purchasedProductIDs = Set<String>()

    private var productsLoaded = false
    private var updates: Task<Void, Never>? = nil

    // Инициализатор
    init() {
        super.init(nibName: nil, bundle: nil) // Вызов инициализатора базового класса
        self.updates = observeTransactionUpdates() // Теперь можно использовать self
    }

    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }


    
    deinit {
        self.updates?.cancel()
    }

    var hasUnlockedPro: Bool {
       return !self.purchasedProductIDs.isEmpty
    }


    func loadProducts() async throws {
        print("Начало загрузки продуктов--=-+_+===")
        guard !self.productsLoaded else {
            print("Продукты уже загружены--=-+_+===")
            return
        }
        self.products = try await Product.products(for: productIds)
        self.productsLoaded = true
        print("Загружено \(products.count) продуктов --=-+_+===")
    }

    func purchase(_ product: Product) async throws {
        let result = try await product.purchase()

        switch result {
        case let .success(.verified(transaction)):   /// success  -успех
           print(" // Удачная покупка")
            await transaction.finish()
            await self.updatePurchasedProducts()
            
        case let .success(.unverified(_, error)):   /// success -  успех ? но
          print(" // Покупка прошла успешно, но транзакцию/чек подтвердить не удается // Возможно, телефон взломан из-за джейлбрейка")
            break
            
        case .pending:                               /// pending - ожидание
            print("// Транзакция ожидает получения SCA (строгой аутентификации клиента) или /или одобрения от Ask to Buy")
            break
            
        case .userCancelled:                        ///userCancelled - пользователь отменил
            // ^^^
            break
        @unknown default:
            break
        }
    }

    func updatePurchasedProducts() async {
        print("вызов ФУНКЦИИ проверки продуктов,!!!! updatePurchasedProducts")
        for await result in Transaction.currentEntitlements {
            guard case .verified(let transaction) = result else {
                continue
            }

            if transaction.revocationDate == nil {
                self.purchasedProductIDs.insert(transaction.productID)
            } else {
                self.purchasedProductIDs.remove(transaction.productID)
            }
        }
    }

    private func observeTransactionUpdates() -> Task<Void, Never> {
          Task(priority: .background) {
              print("Наблюдение за обновлениями транзакций начато")
              for await _ in Transaction.updates {
                  print("Обновление транзакции получено")
                  await self.updatePurchasedProducts()
              }
          }
      }

}
