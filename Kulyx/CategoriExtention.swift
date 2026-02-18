//
//  CategoriExtention.swift
//  Kulyx
//
//  Created by bd01 on 16/02/26.
//

import Foundation
//
//  LoginVCExtension.swift
//  Kulyx
//
//  Created by bd01 on 27/01/26.


import Foundation
import UIKit

extension MealPlanerVC{
    
    func categaryAPICall() {
        
        
        CategoryRequest.categoriCall({
            (responce) in
            switch responce{
            case .Success(let res):
                if res.success == true{
                    print(" categori api run success")
                    self.categories = res.data.categories

                                    print("categories count = \(self.categories.count)")

                                    DispatchQueue.main.async {

                                        // reload full table
                                        self.mealPlanerTBL.reloadData()

                                        // OR reload only category section (BEST)
                                        self.mealPlanerTBL.reloadSections(IndexSet(integer: 2), with: .automatic)
                                    }
                }else {
                    print("api not run success")
                }
            case .CustomError(let error):
                print(error)
            }
        })
    }
}
