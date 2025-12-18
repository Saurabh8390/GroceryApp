//
//  CheckOutViewController.swift
//  GroceryApp
//
//  Created by Mac on 17/12/25.
//

import UIKit

class CheckOutViewController: UIViewController {

    @IBOutlet weak var addressTextView: UITextField!
    
    @IBOutlet weak var codButton: UIButton!
    
    @IBOutlet weak var placeOrderButton: UIButton!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
      setupUI()
        
    }
    
    private func setupUI(){
        
        addressTextView.layer.borderWidth = 1
        addressTextView.layer.cornerRadius = 10
        addressTextView.layer.borderColor = UIColor.lightGray.cgColor
        
        
        
        codButton.layer.borderWidth = 1
        codButton.layer.cornerRadius = 10
        codButton.layer.borderColor = UIColor.systemGreen.cgColor
        
        updateCodButton(isSelected: false)
        
        placeOrderButton.layer.cornerRadius = 8
        placeOrderButton.backgroundColor = .systemGreen
        placeOrderButton.setTitleColor(.white, for: .normal)
        
    }

    func updateCodButton(isSelected : Bool){
        
        if isSelected {
            
            codButton.backgroundColor = .systemGreen
            codButton.setTitleColor(.white, for: .normal)
            
            codButton.setImage(UIImage(systemName: "checkmark.circle.fill"),for: .normal)
            codButton.tintColor = .white
            codButton.semanticContentAttribute = .forceRightToLeft
            codButton.imageEdgeInsets = UIEdgeInsets(top: 0, left: 8, bottom: 0, right: 0)
            
        }else{
            
            codButton.backgroundColor = .white
            codButton.setTitleColor(.systemGreen, for: .normal)
            codButton.setImage(nil, for: .normal)
            codButton.semanticContentAttribute = .forceLeftToRight
            
        }
        codButton.setTitle("Cash on Delivery", for: .normal)
        
    }
    
    
    @IBAction func btnCodTapped(_ sender: UIButton) {
        sender.isSelected.toggle()
        updateCodButton(isSelected: sender.isSelected)
    }
    
    
    
    
    @IBAction func btnPlaceOrder(_ sender: Any) {
        
        guard let address = addressTextView.text, !address.isEmpty else {
            showAlert(title: "CheckOut", message: "Please enter delivery address")
            return
        }
        
        guard codButton.isSelected else {
            showAlert(title: "CheckOut", message: "Please select a payment method")
            return
        }
        
        saveOrder(address: address)
        
        showAlert(title:"Sucess", message: "Order placed successfully ")
        
    }
    
    private func saveOrder(address: String) {

        let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext

          let order = Order(context: context)
          order.id = UUID()
          order.address = address
          order.totalAmount = CartManager.shared.totalAmount()
          order.date = Date()

          let cartItems = CartManager.shared.fetchCartItems()
        
        for item in cartItems {
                print("Saving item:", item.title ?? "", "Qty:", item.quantity)
            }

          if let firstItem = cartItems.first {
              order.previewImage = firstItem.thumbnail
          }

          for cartItem in cartItems {

              let orderItem = OrderItem(context: context)
              orderItem.id = UUID()
              orderItem.productId = Int64(cartItem.id)
              orderItem.title = cartItem.title
              orderItem.price = cartItem.price
              orderItem.quantity = Int16(cartItem.quantity)
              orderItem.thumbnail = cartItem.thumbnail

              orderItem.order = order
          }
         
          do {
              try context.save()
              
          } catch {
              print("Failed to save order:", error.localizedDescription)
          }
        }
    
    
    
    func showAlert(title: String, message : String){
        
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Ok", style: .cancel))
        present(alert, animated: true)
        
    }

}




