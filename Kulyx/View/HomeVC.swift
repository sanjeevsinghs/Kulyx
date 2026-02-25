//
//  HomeVC.swift
//  Kulyx
//
//  Created by bd01 on 02/02/26.
//

import UIKit
// Testing Ios

class HomeVC: UIViewController {
    
    

    @IBOutlet var tblView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()

        tblView.dataSource = self
        tblView.delegate = self
        
        tblView.register(UINib(nibName: "HomeVCCollectionCell", bundle: nil), forCellReuseIdentifier: "HomeVCCollectionCell")
        
        tblView.register(UINib(nibName: "HoomeVCSecondTBLCell", bundle: nil), forCellReuseIdentifier: "HoomeVCSecondTBLCell")
        
        tblView.register(UINib(nibName: "HomeHeaderCell", bundle: nil), forCellReuseIdentifier: "HomeHeaderCell")
        
        tblView.register(UINib(nibName: "HomeQualityIngredientsCell", bundle: nil), forCellReuseIdentifier: "HomeQualityIngredientsCell")
        
        tblView.register(UINib(nibName: "HomeFooterCell", bundle: nil), forCellReuseIdentifier: "HomeFooterCell")
        
        tblView.register(UINib(nibName: "HomeJobCell", bundle: nil), forCellReuseIdentifier: "HomeJobCell")
        
        tblView.register(UINib(nibName: "HomeJobTableViewCell", bundle: nil), forCellReuseIdentifier: "HomeJobTableViewCell")
        
        tblView.register(UINib(nibName: "HomeJobFooterCell", bundle: nil), forCellReuseIdentifier: "HomeJobFooterCell")
        
        tblView.register(UINib(nibName: "HomeDinnerCell", bundle: nil), forCellReuseIdentifier: "HomeDinnerCell")
    }
    

    @IBAction func menuBtnAction(_ sender: Any) {
//       let storyboard = UIStoryboard(name: "Main", bundle: nil)
//        let loginVC = LoginVC(nibName: "LoginVC", bundle: nil)
//        (withIdentifier: "LoginVC")

        navigationController?.popViewController(animated: true)
    }
}
extension HomeVC: UITableViewDelegate,
                  UITableViewDataSource,
                  UICollectionViewDelegate,
                  UICollectionViewDataSource {
    
    // collection view
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        switch collectionView.tag {
        case 0:
            return 6
        case 1:
            return 6
        case 2:
            return 6
        default:
            return 0
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        switch collectionView.tag {
        case 0:
            
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CollectionViewCell", for: indexPath) as! CollectionViewCell
            return cell
            
        case 1:
            
            let cell =  collectionView.dequeueReusableCell(withReuseIdentifier: "SecondCollectionViewCell", for: indexPath) as! SecondCollectionViewCell
            return cell
            
        case 2:
                let cell =  collectionView.dequeueReusableCell(withReuseIdentifier: "HomeJobCollectionViewCell", for: indexPath) as! HomeJobCollectionViewCell
                return cell

        default:
            return CollectionViewCell()
        }
    }
    // tabble view
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 5
    }
    
    //tblheaders
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        switch section{
        case 1:
            let cell = tableView.dequeueReusableCell(withIdentifier: "HomeHeaderCell")
            return cell
        case 2:
            let cell = tableView.dequeueReusableCell(withIdentifier: "HomeHeaderCell") as! HomeHeaderCell
            cell.lbl.text = "Discover Quality Tools & Ingredients"
            cell.btn.isHidden = true
            return cell
        case 3:
            let cell = tableView.dequeueReusableCell(withIdentifier: "HomeHeaderCell") as! HomeHeaderCell
            cell.lbl.text = "Find Job"
            cell.btn.isHidden = false
            return cell
        default:
            return nil

        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        switch section {
        case 1:
            return 30
        case 2:
            return 20
        case 3:
            return 30
        default:
            return 0
        }
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            return 1
        case 1:
            return 1
        case 2:
            return 4
        case 3:
            return 3
        case 4:
            return 2
        default:
            return 0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0 :
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "HomeVCCollectionCell", for: indexPath) as! HomeVCCollectionCell
            cell.collectionViewHome.tag = 0
            cell.collectionViewHome.dataSource = self
            cell.collectionViewHome.delegate = self
            
            cell.collectionViewHome.register(UINib(nibName: "CollectionViewCell", bundle: nil),forCellWithReuseIdentifier: "CollectionViewCell")
            cell.collectionViewHome.dataSource = self
            cell.collectionViewHome.delegate = self
            
            return cell
            
        case 1:
            let cell = tableView.dequeueReusableCell(withIdentifier: "HoomeVCSecondTBLCell", for: indexPath) as!  HoomeVCSecondTBLCell
            cell.HomeCollectionView.tag = 1
            cell.HomeCollectionView.delegate = self
            cell.HomeCollectionView.dataSource = self
            
            cell.HomeCollectionView.register(UINib(nibName: "SecondCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "SecondCollectionViewCell")
            
            return cell
        case 2:
            if indexPath.row == 3{
                let cell = tableView.dequeueReusableCell(withIdentifier: "HomeFooterCell") as! HomeFooterCell
                return cell

            }else {
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "HomeQualityIngredientsCell", for: indexPath) as!  HomeQualityIngredientsCell
                
                return cell
            }
        case 3:
            if indexPath.row == 0{
                let cell = tableView.dequeueReusableCell(withIdentifier: "HomeJobCell") as! HomeJobCell
                cell.HomeJobCollectionView.tag = 2
                cell.HomeJobCollectionView.delegate = self
                cell.HomeJobCollectionView.dataSource = self
                cell.HomeJobCollectionView.register(UINib(nibName: "HomeJobCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "HomeJobCollectionViewCell")
                cell.HomeJobCollectionView.register(UINib(nibName: "SaifCanMackCollectionCell", bundle: nil), forCellWithReuseIdentifier: "SaifCanMackCollectionCell")
                return cell

            } else if indexPath.row == 2 {
                let cell = tableView.dequeueReusableCell(withIdentifier: "HomeJobFooterCell", for: indexPath) as!  HomeJobFooterCell
                
                return cell
            }else {
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "HomeJobTableViewCell", for: indexPath) as!  HomeJobTableViewCell
                
                return cell
            }
        case 4:
            if indexPath.row == 1{
                let cell = tableView.dequeueReusableCell(withIdentifier: "HomeFooterCell") as! HomeFooterCell
                return cell

            }else {
                
                let cell = tableView.dequeueReusableCell(withIdentifier: "HomeDinnerCell", for: indexPath) as!  HomeDinnerCell
                
                return cell
            }
        default:
            return UITableViewCell()
        }
    
    }
    
    
}

