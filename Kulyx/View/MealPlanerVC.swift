//
//  MealPlanerVC.swift
//  Kulyx
//
//  Created by bd01 on 12/02/26.
//

import UIKit

class MealPlanerVC: UIViewController {

    @IBOutlet var mealPlanerTBL: UITableView!
   
    override func viewDidLoad() {
        super.viewDidLoad()

        mealPlanerTBL.dataSource = self
        mealPlanerTBL.delegate = self
        
        mealPlanerTBL.register(UINib(nibName: "MealPlanerTypeTBLCell", bundle: nil), forCellReuseIdentifier: "MealPlanerTypeTBLCell")
//
//        lmsTBl.register(UINib(nibName: "", bundle: nil), forCellReuseIdentifier: "")
//
//        lmsTBl.register(UINib(nibName: "", bundle: nil), forCellReuseIdentifier: "")
//
//        lmsTBl.register(UINib(nibName: "", bundle: nil), forCellReuseIdentifier: "")
//
//        lmsTBl.register(UINib(nibName: "", bundle: nil), forCellReuseIdentifier: "")
//
        
    }
    

    

}

extension MealPlanerVC: UITableViewDataSource, UITableViewDelegate, UICollectionViewDataSource, UICollectionViewDelegate {
    
    //tblview
    //number Of Sectins
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    //tblview
    //number of row
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            return 1
        default:
            return 0
        }
    }
    
    //tblview
    //cells
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            let cell = tableView.dequeueReusableCell(withIdentifier: "MealPlanerTypeTBLCell", for: indexPath) as! MealPlanerTypeTBLCell

            return cell
            
//            let cell = tableView.dequeueReusableCell(withIdentifier: "MarketFirstCell", for: indexPath) as! MarketFirstCell
//            cell.MarketFirstCollectionCell.dataSource = self
//            cell.MarketFirstCollectionCell.delegate = self
//            cell.MarketFirstCollectionCell.tag = 0
//            cell.MarketFirstCollectionCell.register(UINib(nibName: "MarketFirstCollectionCell", bundle: nil), forCellWithReuseIdentifier: "MarketFirstCollectionCell")
//            return cell
            
        default:
            return UITableViewCell()
        }
        
    }
    
    
    
    // collectionview
    //number of items
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        switch collectionView.tag {
        case 0:
            return 8
        default:
            return 0
        }
    }
    
    //collectionview
    // cells
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        switch collectionView.tag {
        case 0:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MarketFirstCollectionCell", for: indexPath) as! MarketFirstCollectionCell
            
            return cell
        default:
            return CollectionViewCell()
        }
    }
    
    
    
}

