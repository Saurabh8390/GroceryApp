//
//  OrderHistoryViewController.swift
//  GroceryApp
//
//  Created by Mac on 18/12/25.
//

import UIKit
import CoreData
import Kingfisher

class OrderHistoryViewController: UIViewController {

    
    @IBOutlet weak var productOrderTabelView: UITableView!
    
    private var orders: [Order] = []
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Order History"

        productOrderTabelView.delegate = self
        productOrderTabelView.dataSource = self

        let nib = UINib(nibName: "OrderHistoryTableViewCell",bundle: nil)
        productOrderTabelView.register(nib,forCellReuseIdentifier: "OrderHistoryTableViewCell")
    }
    
    override func viewWillAppear(_ animated: Bool) {
            super.viewWillAppear(animated)
            fetchOrders()
        }

       
        private func fetchOrders() {

            let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext

            let request: NSFetchRequest<Order> = Order.fetchRequest()
            request.sortDescriptors = [
                NSSortDescriptor(key: "date", ascending: false)
            ]

            orders = (try? context.fetch(request)) ?? []
            productOrderTabelView.reloadData()
        }
    }

// MARK: - TableView DataSource

extension OrderHistoryViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView,numberOfRowsInSection section: Int) -> Int {
            orders.count
        }

    func tableView(_ tableView: UITableView,cellForRowAt indexPath: IndexPath) -> UITableViewCell {

    let cell = tableView.dequeueReusableCell(withIdentifier: "OrderHistoryTableViewCell",for: indexPath) as! OrderHistoryTableViewCell

            let order = orders[indexPath.row]

           
            if let imageUrl = order.previewImage,
               let url = URL(string: imageUrl) {
                cell.productImageView.kf.setImage(with: url)
            }

            
            let formatter = DateFormatter()
            formatter.dateStyle = .medium
            formatter.timeStyle = .short
            cell.orderDateLabel.text = "Order on \(formatter.string(from: order.date ?? Date()))"

        if let items = order.items as? Set<OrderItem> {
            let totalItems = items.reduce(0) { $0 + Int($1.quantity) }
            cell.totalItemsLabel.text = "Items: \(totalItems)"
        }


            
            cell.totalAmountLabel.text =
                "Total: ₹\(String(format: "%.2f", order.totalAmount))"

            return cell
        }
    }

// MARK: - TableView Delegate

    extension OrderHistoryViewController: UITableViewDelegate {

        func tableView(_ tableView: UITableView,
                       heightForRowAt indexPath: IndexPath) -> CGFloat {
            200
    }
}
