//
//  CartProductTableViewCell.swift
//  GroceryApp
//
//  Created by Mac on 17/12/25.
//

import UIKit

class CartProductTableViewCell: UITableViewCell {

    
    @IBOutlet weak var productNameLabel: UILabel!
    
    @IBOutlet weak var productPrice: UILabel!
    
    @IBOutlet weak var productCategoryLabel: UILabel!
    
    @IBOutlet weak var totalPriceLabel: UILabel!
    
    @IBOutlet weak var productImageView: UIImageView!
    
    @IBOutlet weak var stepper: UIStepper!
    
    
    @IBOutlet weak var quantityLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

       
    }
    
    override func prepareForReuse() {
           super.prepareForReuse()
           stepper.value = 1
           quantityLabel.text = "1"
           totalPriceLabel.text = "0"
       }
    
    @IBAction func cartStepper(_ sender: Any) {
        
        
        
    }
    
    
}
