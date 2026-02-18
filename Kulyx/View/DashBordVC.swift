//
//  DashBordVC.swift
//  Kulyx
//
//  Created by bd01 on 12/02/26.
//

import UIKit

class DashBordVC: UIViewController {

    @IBOutlet var dashBordTBL: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()

        dashBordTBL.dataSource = self
        dashBordTBL.delegate = self
        
        dashBordTBL.register(UINib(nibName: "DashBordFirstTBLCell", bundle: nil), forCellReuseIdentifier: "DashBordFirstTBLCell")

        dashBordTBL.register(UINib(nibName: "DashbordSecondTBLCell", bundle: nil), forCellReuseIdentifier: "DashbordSecondTBLCell")

        dashBordTBL.register(UINib(nibName: "HomeHeaderCell", bundle: nil), forCellReuseIdentifier: "HomeHeaderCell")

        dashBordTBL.register(UINib(nibName: "DashbordLearninTBLCell", bundle: nil), forCellReuseIdentifier: "DashbordLearninTBLCell")
//
//        dashBordTBL.register(UINib(nibName: "", bundle: nil), forCellReuseIdentifier: "")
//
        
    }
    

    

}


extension DashBordVC: UITableViewDataSource, UITableViewDelegate, UICollectionViewDataSource, UICollectionViewDelegate {
    
    //tblview
    //number Of Sectins
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 4
    }
    
    //tblview
    //number of row
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            return 1
        case 1:
            return 1
        case 2:
            return 3
        case 3:
            return 2
        default:
            return 0
        }
    }
    
    //tblview
    //cells
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            let cell = tableView.dequeueReusableCell(withIdentifier: "DashBordFirstTBLCell", for: indexPath) as! DashBordFirstTBLCell
            cell.DashbordFirstCollectionView.dataSource = self
            cell.DashbordFirstCollectionView.delegate = self
            cell.DashbordFirstCollectionView.tag = 0
            cell.DashbordFirstCollectionView.register(UINib(nibName: "DashbordFirstCollectionCell", bundle: nil), forCellWithReuseIdentifier: "DashbordFirstCollectionCell")
            return cell
            
        case 1:
            let cell = tableView.dequeueReusableCell(withIdentifier: "DashbordSecondTBLCell", for: indexPath) as! DashbordSecondTBLCell
            cell.DashbordSecondCellectionView.dataSource = self
            cell.DashbordSecondCellectionView.delegate = self
            cell.DashbordSecondCellectionView.tag = 1
            cell.DashbordSecondCellectionView.register(UINib(nibName: "DashbordSecondCellectionCell", bundle: nil), forCellWithReuseIdentifier: "DashbordSecondCellectionCell")
            return cell
            
        case 2:
            if indexPath.row == 0 {
                let cell = tableView.dequeueReusableCell(withIdentifier: "HomeHeaderCell", for: indexPath) as! HomeHeaderCell
                cell.lbl.text = "    Learning & Courses"
                return cell
            } else {
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "DashbordLearninTBLCell", for: indexPath) as! DashbordLearninTBLCell
                return cell
            }
        case 3:
            if indexPath.row == 0 {
                let cell = tableView.dequeueReusableCell(withIdentifier: "HomeHeaderCell", for: indexPath) as! HomeHeaderCell
                cell.lbl.text = "    Jobs & Career"
                return cell
            } else {
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "DashbordLearninTBLCell", for: indexPath) as! DashbordLearninTBLCell
                return cell
            }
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
        case 1:
            return 3
        default:
            return 0
        }
    }
    
    //collectionview
    // cells
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        switch collectionView.tag {
        case 0:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "DashbordFirstCollectionCell", for: indexPath) as! DashbordFirstCollectionCell
            
            return cell
        case 1:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "DashbordSecondCellectionCell", for: indexPath) as! DashbordSecondCellectionCell
            
            return cell
        default:
            return CollectionViewCell()
        }
    }
    
    
    
}

