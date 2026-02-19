////
////  TrendingProductExtention.swift
////  Kulyx
////
////  Created by bd01 on 17/02/26.
////
//
//import Foundation
//
//import UIKit
//
//extension MealPlanerVC{
//    
//    func trendingProductAPICall() {
//        
//        
//        TrendingProductRequest.trendingProductCall({
//            (responce) in
//            switch responce{
//            case .Success(let res):
//                if res.success == true{
//                    print("trendingProduct  api run success")
//                    self.trendingProducts = res.data.products
//
//                                    print("trendingProduct count = \(self.trendingProducts.count)")
//
//                                    DispatchQueue.main.async {
//
//                                        // reload full table
//                                        self.mealPlanerTBL.reloadData()
//
//                                        // OR reload only category section (BEST)
//                                        self.mealPlanerTBL.reloadSections(IndexSet(integer: 2), with: .automatic)
//                                    }
//                }else {
//                    print("api not run success")
//                }
//            case .CustomError(let error):
//                print(error)
//            }
//        })
//    }
//}
