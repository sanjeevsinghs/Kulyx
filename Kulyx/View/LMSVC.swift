//
//  LMSVC.swift
//  Kulyx
//
//  Created by bd01 on 12/02/26.
//

import UIKit

class LMSVC: UIViewController {

    @IBOutlet var lmsTBl: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()

        lmsTBl.dataSource = self
        lmsTBl.delegate = self
        
        lmsTBl.register(UINib(nibName: "GetJobTBLCell", bundle: nil), forCellReuseIdentifier: "GetJobTBLCell")

        lmsTBl.register(UINib(nibName: "LMSHeaderTBLCell", bundle: nil), forCellReuseIdentifier: "LMSHeaderTBLCell")

        lmsTBl.register(UINib(nibName: "SafeDetailsTBLCell", bundle: nil), forCellReuseIdentifier: "SafeDetailsTBLCell")

        lmsTBl.register(UINib(nibName: "TrendingJobWithTypeTBLCell", bundle: nil), forCellReuseIdentifier: "TrendingJobWithTypeTBLCell")

        lmsTBl.register(UINib(nibName: "SaifProfileTBLCell", bundle: nil), forCellReuseIdentifier: "SaifProfileTBLCell")


        
    }
    

}

extension LMSVC: UITableViewDataSource, UITableViewDelegate, UICollectionViewDataSource, UICollectionViewDelegate {
    
    //tblview
    //number Of Sectins
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 5
    }
    
    //tblview
    //number of row
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            return 1
        case 1:
            return 4
        case 2:
            return 1
        case 3:
            return 2
        case 4:
            return 7
        default:
            return 0
        }
    }
    
    //tblview
    //cells
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            let cell = tableView.dequeueReusableCell(withIdentifier: "GetJobTBLCell", for: indexPath) as! GetJobTBLCell

            return cell
            
//            let cell = tableView.dequeueReusableCell(withIdentifier: "MarketFirstCell", for: indexPath) as! MarketFirstCell
//            cell.MarketFirstCollectionCell.dataSource = self
//            cell.MarketFirstCollectionCell.delegate = self
//            cell.MarketFirstCollectionCell.tag = 0
//            cell.MarketFirstCollectionCell.register(UINib(nibName: "MarketFirstCollectionCell", bundle: nil), forCellWithReuseIdentifier: "MarketFirstCollectionCell")
//            return cell
            
        case 1:
            if indexPath.row == 0{
                let cell = tableView.dequeueReusableCell(withIdentifier: "LMSHeaderTBLCell", for: indexPath) as! LMSHeaderTBLCell
                
                return cell
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: "SafeDetailsTBLCell", for: indexPath) as! SafeDetailsTBLCell
                
                cell.saifCollectionCell.dataSource = self
                            cell.saifCollectionCell.delegate = self
                            cell.saifCollectionCell.tag = 0
                            cell.saifCollectionCell.register(UINib(nibName: "SaifCanMackCollectionCell", bundle: nil), forCellWithReuseIdentifier: "SaifCanMackCollectionCell")
                return cell
            }
            
            case 2:
                
                    let cell = tableView.dequeueReusableCell(withIdentifier: "TrendingJobWithTypeTBLCell", for: indexPath) as! TrendingJobWithTypeTBLCell
                    
                    cell.JobTypeCollectionView.dataSource = self
                    cell.JobTypeCollectionView.delegate = self
                    cell.JobTypeCollectionView.tag = 1
                    cell.JobTypeCollectionView.register(UINib(nibName: "TrendingJobTypeCollectionCell", bundle: nil), forCellWithReuseIdentifier: "TrendingJobTypeCollectionCell")
                    return cell
        case 3:
            
            if indexPath.row == 0{
                let cell = tableView.dequeueReusableCell(withIdentifier: "LMSHeaderTBLCell", for: indexPath) as! LMSHeaderTBLCell
                
                return cell
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: "SaifProfileTBLCell", for: indexPath) as! SaifProfileTBLCell
                
                cell.saifProfileCollecttionView.dataSource = self
                            cell.saifProfileCollecttionView.delegate = self
                            cell.saifProfileCollecttionView.tag = 2
                            cell.saifProfileCollecttionView.register(UINib(nibName: "SaifProfileCollectionCell", bundle: nil), forCellWithReuseIdentifier: "SaifProfileCollectionCell")
                return cell
            }
            
        case 4:
            if indexPath.row == 0{
                let cell = tableView.dequeueReusableCell(withIdentifier: "LMSHeaderTBLCell", for: indexPath) as! LMSHeaderTBLCell
                
                return cell
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: "SafeDetailsTBLCell", for: indexPath) as! SafeDetailsTBLCell
                
                cell.saifCollectionCell.dataSource = self
                cell.saifCollectionCell.delegate = self
                cell.saifCollectionCell.tag = 0
                cell.saifCollectionCell.register(UINib(nibName: "SaifCanMackCollectionCell", bundle: nil), forCellWithReuseIdentifier: "SaifCanMackCollectionCell")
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
            return 8
        case 2:
            return 4
        default:
            return 0
        }
    }
    
    //collectionview
    // cells
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        switch collectionView.tag {
        case 0:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SaifCanMackCollectionCell", for: indexPath) as! SaifCanMackCollectionCell
            
            return cell
        case 1:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "TrendingJobTypeCollectionCell", for: indexPath) as! TrendingJobTypeCollectionCell
            
            return cell
            case 2:
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SaifProfileCollectionCell", for: indexPath) as! SaifProfileCollectionCell
                
                return cell
        default:
            return CollectionViewCell()
        }
    }
    
    
    
}

