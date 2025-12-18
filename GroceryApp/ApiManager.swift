//
//  ApiManager.swift
//  GroceryApp
//
//  Created by Mac on 17/12/25.
//

import Foundation
import Alamofire
import CoreData
import UIKit



final class ApiManager {
    
    
    static let shared = ApiManager()
    
    var dataFromCoreData : [ProductDetail] = []
    
    
    func productUrlFetch(){
        
        guard let url = URL(string: Constant.urlString ) else {
            return
        }
        
        AF.request(url).response { reponsedata in
            
            switch reponsedata.result {
                
            case .success(let data):
                let decodeData = try! JSONDecoder().decode(ProductData.self, from: data!)
                self.saveDataToCoreData(productsDetail: decodeData.products)
                
            case .failure(let error):
                print(error.localizedDescription)
            }
            
            
        }
        
    }
    
// checking duplicate
    
    func checkProductSavedAlready(id : Int32) -> Bool{
        
        let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
        
        let fetchRequest : NSFetchRequest<ProductDetail> = ProductDetail.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %d", id)
        
        do{
            let count = try context.count(for: fetchRequest)
            return count > 0
        }catch{
            print("Error duplicate")
            return false
        }
        
    }
    
 // data store to core data
    
    func saveDataToCoreData(productsDetail : [Product]){
        
        let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
        
        for item in productsDetail {
            
            if checkProductSavedAlready(id: Int32(item.id)){
                
                continue
            }
            
            let itemDetail = ProductDetail(context: context)
            
            itemDetail.title = item.title
            itemDetail.category = item.category
            itemDetail.price = item.price
            itemDetail.thumnail = item.thumbnail
            itemDetail.id = Int32(item.id)
            
            
        }
        
        do{
            try context.save()
        }catch{
            print("Error")
        }
        
    }
    
    
// fetch data from core data
    
    func retriveDataFromCoreData(){
        
        let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
        
        let fetchData = NSFetchRequest<ProductDetail>(entityName: "ProductDetail")
        
        dataFromCoreData = try! context.fetch(fetchData)
        
        
    
        
    }
    
    
}
