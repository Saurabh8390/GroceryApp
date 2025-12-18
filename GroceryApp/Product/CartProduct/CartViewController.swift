//
//  CartViewController.swift
//  GroceryApp
//
//  Created by Mac on 17/12/25.
//

import UIKit
import Kingfisher

class CartViewController: UIViewController {

    @IBOutlet weak var cartProductTableView: UITableView!
    
    @IBOutlet weak var totalAmountLabel: UILabel!
    
    @IBOutlet weak var buyNowButton: UIButton!
    
    
    
    var cartItems: [CartItem] = []
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        cartProductTableView.delegate = self
        cartProductTableView.dataSource = self
        
        let uiNib = UINib(nibName: "CartProductTableViewCell", bundle: nil)
        cartProductTableView.register(uiNib, forCellReuseIdentifier: "CartProductTableViewCell")
        
      
       
    }
    
    override func viewWillAppear(_ animated: Bool) {
        reloadCart()
    }
    
    func reloadCart() {
            cartItems = CartManager.shared.fetchCartItems()
            totalAmountLabel.text =
                "Total: ₹\(CartManager.shared.totalAmount())"
            cartProductTableView.reloadData()
        }
    
    
    @IBAction func btnBuyNow(_ sender: Any) {
        
        print("Buy Now tapped")
        
        let cv = storyboard?.instantiateViewController(withIdentifier: "CheckOutViewController") as! CheckOutViewController
        
        self.navigationController?.pushViewController(cv, animated: true)
        
    }
    

    

}

// MARK: - TableView DataSource

extension CartViewController : UITableViewDataSource {
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return cartItems.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cartProductTableViewCell = cartProductTableView.dequeueReusableCell(withIdentifier: "CartProductTableViewCell", for: indexPath) as! CartProductTableViewCell
        
        let product = cartItems[indexPath.row]
        
        cartProductTableViewCell.productNameLabel.text = "Name : \(product.title ?? "")"
        cartProductTableViewCell.productPrice.text = "Price : \(product.price)"
        cartProductTableViewCell.productCategoryLabel.text = "Category : \(product.category ?? "")"
        
        let url = URL(string: product.thumbnail!)
        cartProductTableViewCell.productImageView.kf.setImage(with: url)
        
        cartProductTableViewCell.stepper.tag = indexPath.row
        
        cartProductTableViewCell.stepper.value = Double(product.quantity)
        cartProductTableViewCell.quantityLabel.text = "\(product.quantity)"

        
        cartProductTableViewCell.totalPriceLabel.text = "\(product.price)"
        
        
        cartProductTableViewCell.stepper.addTarget(self, action: #selector(stepperValueChanged), for: .valueChanged)
        
        
        return cartProductTableViewCell
        
        
    }
    
    
    @objc func stepperValueChanged(_ sender: UIStepper) {
        
        let index = sender.tag
        let item = cartItems[index]
        
        let newQuantity = Int(sender.value)
        
        CartManager.shared.updateQuantity(
            productId: item.id,
            quantity: newQuantity
        )
        
        reloadCart()
    }
    
    
}
    

// MARK: - TableView Delegate

extension CartViewController : UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 200
    }
    
}


