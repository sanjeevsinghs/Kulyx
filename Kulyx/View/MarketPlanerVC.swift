//
//  MarketPlanerVC.swift
//  Kulyx
//
//  Created by bd01 on 06/02/26.
//

import UIKit

class MarketPlanerVC: UIViewController {

    @IBOutlet var viewTaskBtn: UIButton!
    @IBOutlet var marketTblView: UITableView!
    @IBOutlet var imptyView: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()

        imptyView.isHidden = false
        marketTblView.isHidden = true
        
        
        
        
        
        marketTblView.dataSource = self
        marketTblView.delegate = self
        
        marketTblView.register(UINib(nibName: "MarketFirstCell", bundle: nil), forCellReuseIdentifier: "MarketFirstCell")
        
        marketTblView.register(UINib(nibName: "marketTblSecondCell", bundle: nil), forCellReuseIdentifier: "marketTblSecondCell")
        
        marketTblView.register(UINib(nibName: "WeekalychalagesTblCell", bundle: nil), forCellReuseIdentifier: "WeekalychalagesTblCell")
        
        marketTblView.register(UINib(nibName: "AchievementsTBLCell", bundle: nil), forCellReuseIdentifier: "AchievementsTBLCell")
        
        marketTblView.register(UINib(nibName: "MemberShipTBLCell", bundle: nil), forCellReuseIdentifier: "MemberShipTBLCell")
        
        marketTblView.register(UINib(nibName: "LearderBordTBLCell", bundle: nil), forCellReuseIdentifier: "LearderBordTBLCell")
        
    }
    
    @IBAction func viewTaskBtnClick(_ sender: UIButton) {
        marketTblView.isHidden = false
    }
    
}

extension MarketPlanerVC: UITableViewDataSource, UITableViewDelegate, UICollectionViewDataSource, UICollectionViewDelegate {
    
    //tblview
    //number Of Sectins
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 6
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
            return 1
        case 3:
            return 3
        case 4:
            return 1
        case 5:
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
            let cell = tableView.dequeueReusableCell(withIdentifier: "MarketFirstCell", for: indexPath) as! MarketFirstCell
            cell.MarketFirstCollectionCell.dataSource = self
            cell.MarketFirstCollectionCell.delegate = self
            cell.MarketFirstCollectionCell.tag = 0
            cell.MarketFirstCollectionCell.register(UINib(nibName: "MarketFirstCollectionCell", bundle: nil), forCellWithReuseIdentifier: "MarketFirstCollectionCell")
           
            cell.MarketFirstCollectionCell.register(UINib(nibName: "SaifCanMackCollectionCell", bundle: nil), forCellWithReuseIdentifier: "SaifCanMackCollectionCell")
            return cell
        case 1:
            let cell = tableView.dequeueReusableCell(withIdentifier: "marketTblSecondCell", for: indexPath) as! marketTblSecondCell
            
            return cell
        case 2:
            let cell = tableView.dequeueReusableCell(withIdentifier: "WeekalychalagesTblCell", for: indexPath) as! WeekalychalagesTblCell
            
            return cell
        case 3:
            let cell = tableView.dequeueReusableCell(withIdentifier: "AchievementsTBLCell", for: indexPath) as! AchievementsTBLCell
            
            return cell
        case 4:
            let cell = tableView.dequeueReusableCell(withIdentifier: "MemberShipTBLCell", for: indexPath) as! MemberShipTBLCell
            
            return cell
        case 5:
            let cell = tableView.dequeueReusableCell(withIdentifier: "LearderBordTBLCell", for: indexPath) as! LearderBordTBLCell
            
            return cell
            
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
            if indexPath.row == 0{
                
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MarketFirstCollectionCell", for: indexPath) as! MarketFirstCollectionCell
                
                return cell
            }else{
                
                let cell =  collectionView.dequeueReusableCell(withReuseIdentifier: "SaifCanMackCollectionCell", for: indexPath) as! SaifCanMackCollectionCell
                return cell
            
            }
        default:
            return CollectionViewCell()
        }
    }
    
    
    
}
