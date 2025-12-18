//
//  ProductModel.swift
//  GroceryApp
//
//  Created by Mac on 17/12/25.
//

import Foundation

struct ProductData : Decodable {
    
    var products : [Product]
    var total : Int
    var skip : Int
    var limit : Int
    
}

struct Product : Decodable {
    
    var id : Int
    var title : String
    var description : String
    var category : String
    var price : Double
    var discountPercentage : Double
    var rating : Double
    var stock : Int
    var tags : [String]
    var brand : String?
    var sku : String
    var weight : Int
    var dimensions : Dimensions
    var warrantyInformation : String
    var shippingInformation : String
    var availabilityStatus : String
    var reviews : [Reviews]
    var returnPolicy : String
    var minimumOrderQuantity : Int
    var meta : Meta
    var images : [String]?
    var thumbnail : String
    
}

struct Dimensions : Decodable {
    
   var width : Double
   var height : Double
   var depth : Double
    
    
}

struct Reviews : Decodable {
    
   var rating : Int
   var comment : String
   var date  : String
   var reviewerName : String
   var reviewerEmail : String
    
}

struct Meta : Decodable {
    
    var createdAt : String
    var updatedAt : String
    var barcode : String
    var qrCode : String
    
    
}

