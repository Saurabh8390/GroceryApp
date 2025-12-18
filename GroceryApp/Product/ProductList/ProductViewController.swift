//
//  ProductViewController.swift
//  GroceryApp
//
//  Created by Mac on 17/12/25.
//

import UIKit
import Kingfisher

class ProductViewController: UIViewController {

    @IBOutlet weak var productSearchBar: UISearchBar!
    
    @IBOutlet weak var productTableView: UITableView!
    
    var loder = UIActivityIndicatorView(style: .large)
    var dataEmptyLabel = UILabel()
    
    var filterdProducts : [ProductDetail] = []
    var isSearching = false
    
    var displayedProducts: [ProductDetail] {
        if isSearching {
            return filterdProducts
        } else {
            return viewModel.products
        }
    }


    
    var viewModel = ProductViewModel()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        registerTable()
        registerCell()
        setupUI()
        observeViewModel()
        viewModel.fetchProduct()
        
       
    }
    
    
    func registerTable(){
        
        productTableView.dataSource = self
        productTableView.delegate = self
        
        
    }
    
    func registerCell(){
        
        let uiNIb = UINib(nibName: "ProductTableViewCell", bundle: nil)
        productTableView.register(uiNIb, forCellReuseIdentifier: "ProductTableViewCell")
        
        
    }
    
    func setupUI(){
        
        //searchBar
        productSearchBar.delegate = self
        productSearchBar.placeholder = "Search product.."
        
        //loder
        loder.center = view.center
        loder.hidesWhenStopped = true
        view.addSubview(loder)
        
        //emptydata
        dataEmptyLabel.text = "No data found"
        dataEmptyLabel.textColor = .gray
        dataEmptyLabel.textAlignment = .center
        dataEmptyLabel.isHidden = true
        dataEmptyLabel.frame = view.bounds
        view.addSubview(dataEmptyLabel)
        
    }
    
    
    
    private func observeViewModel() {
            viewModel.eventHandler = { event in
                switch event {

                case .loading:
                    print("Loading...")

                case .stoploading:
                    print("Stop loader")

                case .loaded:
                    DispatchQueue.main.async {
                        self.productTableView.reloadData()
                    }

                case .error(let error):
                    print(error.localizedDescription)
                }
            }
        }
    
    
    func showemptyState(){
        
        dataEmptyLabel.isHidden = false
        productTableView.isHidden = true
        
    }
    
    func hideEmptyState(){
        
        dataEmptyLabel.isHidden = true
        productTableView.isHidden = false
        
    }
    
    

}

// MARK: - TableView DataSource

extension ProductViewController : UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {

        let count = displayedProducts.count

            if count == 0 {
                showemptyState()
            } else {
                hideEmptyState()
            }

            return count
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let productTableViewCell = productTableView.dequeueReusableCell(withIdentifier: "ProductTableViewCell", for: indexPath) as! ProductTableViewCell
        
        
        
        let product = displayedProducts[indexPath.row]
        
        productTableViewCell.productNameLabel.text = "Name : \(product.title ?? "")"
        productTableViewCell.productCategoryLabel.text = "Category : \(product.category ?? "")"
        productTableViewCell.productPrice.text = "Price : \(product.price)"
        
        let url = URL(string: product.thumnail!)
        productTableViewCell.productImageView.kf.setImage(with: url)
        
        productTableViewCell.addToCartButton.tag = indexPath.row
        
        let isInCart = CartManager.shared.isInCart(productId: product.id)
        let imageName = isInCart ? "cart.fill" : "cart"
        productTableViewCell.addToCartButton.setImage(
            UIImage(systemName: imageName),
            for: .normal
        )
        
        productTableViewCell.addToCartButton.addTarget(self, action: #selector(onClickCartBtn), for: .touchUpInside)
        
        return productTableViewCell
        
    }
    
    
    @objc func onClickCartBtn(sender: UIButton){
        
        let product = displayedProducts[sender.tag]

            if CartManager.shared.isInCart(productId: product.id) {
                CartManager.shared.removeProduct(productId: product.id)
                sender.setImage(UIImage(systemName: "cart"), for: .normal)
            } else {
                CartManager.shared.addProduct(product)
                sender.setImage(UIImage(systemName: "cart.fill"), for: .normal)
            }
        }
    
}

// MARK: - TableView Delegate

extension ProductViewController : UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        200
    }
    
}

// MARK: - SearchBar Delegate

extension ProductViewController : UISearchBarDelegate {
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        
        if searchText.isEmpty{
            isSearching = false
            filterdProducts.removeAll()
        }
        else{
            isSearching = true
            filterdProducts = viewModel.products.filter {
              $0.title?.lowercased().contains(searchText.lowercased()) ?? false
            }
        }
        
        productTableView.reloadData()
    }
    
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        
        productSearchBar.text = ""
        productSearchBar.resignFirstResponder()
        isSearching = false
        productTableView.reloadData()
        
    }
    
}




