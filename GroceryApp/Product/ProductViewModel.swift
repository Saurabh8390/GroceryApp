//
//  ProductViewModel.swift
//  GroceryApp
//
//  Created by Mac on 17/12/25.
//

import Foundation

class ProductViewModel {
    
    var products : [ProductDetail] = []
    var eventHandler : ((Event) -> Void)?
    
    let apiManager = ApiManager.shared
    
    func fetchProduct(){
        
        
        
        apiManager.productUrlFetch()
        
        DispatchQueue.main.async {
            self.apiManager.retriveDataFromCoreData()
            self.products = self.apiManager.dataFromCoreData
            self.eventHandler?(.loaded)
            self.eventHandler?(.stoploading)
        }
        
    }
    
}


extension ProductViewModel {
    
    enum Event {
        case loading
        case stoploading
        case loaded
        case error(Error)
    }
    
    
}
