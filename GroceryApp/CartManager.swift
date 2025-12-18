//
//  CartManager.swift
//  GroceryApp
//
//  Created by Mac on 17/12/25.
//

import Foundation

import UIKit
import CoreData

final class CartManager {

    static let shared = CartManager()
    private init() {}

   
    private let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext

    func fetchCartItems() -> [CartItem] {
        let request: NSFetchRequest<CartItem> = CartItem.fetchRequest()
        return (try? context.fetch(request)) ?? []
    }

    
    func addProduct(_ product: ProductDetail) {

        if let existingItem = fetchItem(by: product.id) {
            
            existingItem.quantity += 1
        } else {
            
            let cartItem = CartItem(context: context)
            cartItem.id = product.id
            cartItem.title = product.title
            cartItem.category = product.category
            cartItem.price = product.price
            cartItem.thumbnail = product.thumnail
            cartItem.quantity = 1
        }
        saveContext()
    }

    
    func updateQuantity(productId: Int32, quantity: Int) {

        guard let item = fetchItem(by: productId) else { return }

        if quantity <= 0 {
            
            context.delete(item)
        } else {
            item.quantity = Int32(quantity)
        }
        saveContext()
    }

    
    func removeProduct(productId: Int32) {
        
        if let item = fetchItem(by: productId) {
            context.delete(item)
            saveContext()
        }
        
    }

    
    func isInCart(productId: Int32) -> Bool {
        return fetchItem(by: productId) != nil
    }

    
    func quantity(for productId: Int32) -> Int {
        return Int(fetchItem(by: productId)?.quantity ?? 0)
    }

   
    func totalAmount() -> Double {
        
        fetchCartItems().reduce(0) {
            $0 + (Double($1.quantity) * $1.price)
        }
        
    }

    
    private func fetchItem(by id: Int32) -> CartItem? {
        
        let request: NSFetchRequest<CartItem> = CartItem.fetchRequest()
        request.predicate = NSPredicate(format: "id == %d", id)
        return try? context.fetch(request).first
        
    }

    
    private func saveContext() {
        do {
            try context.save()
        } catch {
            print("Cart save error:", error.localizedDescription)
        }
    }
    
    
}
