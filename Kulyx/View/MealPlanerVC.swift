//
//  MealPlanerVC.swift
//  Kulyx
//
//  Created by bd01 on 12/02/26.
//

import UIKit
import AlamofireImage

class MealPlanerVC: UIViewController {

    @IBOutlet var mealPlanerTBL: UITableView!
    
    var trendingProducts:[Product] = []
    var categories: [Category] = []

    override func viewDidLoad() {
        super.viewDidLoad()

       
        
        mealPlanerTBL.dataSource = self
        mealPlanerTBL.delegate = self
        
        mealPlanerTBL.register(UINib(nibName: "MealPlanerTypeTBLCell", bundle: nil), forCellReuseIdentifier: "MealPlanerTypeTBLCell")

        mealPlanerTBL.register(UINib(nibName: "DiscoverTBLCell", bundle: nil), forCellReuseIdentifier: "DiscoverTBLCell")
        
        mealPlanerTBL.register(UINib(nibName: "LMSHeaderTBLCell", bundle: nil), forCellReuseIdentifier: "LMSHeaderTBLCell")

        mealPlanerTBL.register(UINib(nibName: "TrendingThisWeekTBLCell", bundle: nil), forCellReuseIdentifier: "TrendingThisWeekTBLCell")

        mealPlanerTBL.register(UINib(nibName: "MealplanerShopByCategaryTBLCell", bundle: nil), forCellReuseIdentifier: "MealplanerShopByCategaryTBLCell")

        categaryAPICall()
        trendingProductAPICall()
        
    }
    

    

}

extension MealPlanerVC: UITableViewDataSource, UITableViewDelegate, UICollectionViewDataSource, UICollectionViewDelegate {
    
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
            return 1
        case 2:
            return 2
        case 3:
            return 2
        case 4:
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
            let cell = tableView.dequeueReusableCell(withIdentifier: "MealPlanerTypeTBLCell", for: indexPath) as! MealPlanerTypeTBLCell
            cell.MealplanerFirstCollView.dataSource = self
            cell.MealplanerFirstCollView.delegate = self
            cell.MealplanerFirstCollView.tag = 0
            cell.MealplanerFirstCollView.register(UINib(nibName: "MarketFirstCollectionCell", bundle: nil), forCellWithReuseIdentifier: "MarketFirstCollectionCell")
           
            cell.MealplanerFirstCollView.register(UINib(nibName: "TrendingJobTypeCollectionCell", bundle: nil), forCellWithReuseIdentifier: "TrendingJobTypeCollectionCell")

            return cell
            
//            let cell = tableView.dequeueReusableCell(withIdentifier: "MarketFirstCell", for: indexPath) as! MarketFirstCell
//            cell.MarketFirstCollectionCell.dataSource = self
//            cell.MarketFirstCollectionCell.delegate = self
//            cell.MarketFirstCollectionCell.tag = 0
//            cell.MarketFirstCollectionCell.register(UINib(nibName: "MarketFirstCollectionCell", bundle: nil), forCellWithReuseIdentifier: "MarketFirstCollectionCell")
//            return cell
        case 1 :
            let cell = tableView.dequeueReusableCell(withIdentifier: "DiscoverTBLCell", for: indexPath) as! DiscoverTBLCell
            return cell
            
            case 2 :
                
            if indexPath.row == 0{
                let cell = tableView.dequeueReusableCell(withIdentifier: "LMSHeaderTBLCell", for: indexPath) as! LMSHeaderTBLCell
            cell.lbl.text = "Shop by Categories"
            cell.btn.isHidden = true
                return cell
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: "MealplanerShopByCategaryTBLCell", for: indexPath) as!
                MealplanerShopByCategaryTBLCell
                cell.MealplanerShopByCategaryCollectionView.dataSource = self
                            cell.MealplanerShopByCategaryCollectionView.delegate = self
                            cell.MealplanerShopByCategaryCollectionView.tag = 1
                            cell.MealplanerShopByCategaryCollectionView.reloadData()
                            cell.MealplanerShopByCategaryCollectionView.register(UINib(nibName: "MealplanerShopByCategaryCollectionCell", bundle: nil), forCellWithReuseIdentifier: "MealplanerShopByCategaryCollectionCell")

                return cell
            }
            
        case 3 :
            
        if indexPath.row == 0{
            let cell = tableView.dequeueReusableCell(withIdentifier: "LMSHeaderTBLCell", for: indexPath) as! LMSHeaderTBLCell
        cell.lbl.text = "Trending This Weak (9)"
        cell.btn.isHidden = false
            return cell
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: "TrendingThisWeekTBLCell", for: indexPath) as!
            TrendingThisWeekTBLCell
            cell.TrendingThisWeekCollCell.dataSource = self
                        cell.TrendingThisWeekCollCell.delegate = self
                        cell.TrendingThisWeekCollCell.tag = 2
                        cell.TrendingThisWeekCollCell.reloadData()
                        cell.TrendingThisWeekCollCell.register(UINib(nibName: "MealPlanerDissCollectionCell", bundle: nil), forCellWithReuseIdentifier: "MealPlanerDissCollectionCell")
            return cell
        }
        case 4 :
            
        if indexPath.row == 0{
            let cell = tableView.dequeueReusableCell(withIdentifier: "LMSHeaderTBLCell", for: indexPath) as! LMSHeaderTBLCell
        cell.lbl.text = "Grocery & Kitchen"
        cell.btn.isHidden = false
            return cell
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: "TrendingThisWeekTBLCell", for: indexPath) as!
            TrendingThisWeekTBLCell
            cell.TrendingThisWeekCollCell.dataSource = self
                        cell.TrendingThisWeekCollCell.delegate = self
                        cell.TrendingThisWeekCollCell.tag = 2
                        cell.TrendingThisWeekCollCell.register(UINib(nibName: "MealPlanerDissCollectionCell", bundle: nil), forCellWithReuseIdentifier: "MealPlanerDissCollectionCell")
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
            return categories.count
        case 2:
            return trendingProducts.count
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
                
                let cell =  collectionView.dequeueReusableCell(withReuseIdentifier: "TrendingJobTypeCollectionCell", for: indexPath) as! TrendingJobTypeCollectionCell
                return cell
            
            }
        case 1:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MealplanerShopByCategaryCollectionCell", for: indexPath) as! MealplanerShopByCategaryCollectionCell
            
            cell.Nemelbl.text = categories[indexPath.row].name
            cell.MarketPlanerImage.af.setImage(withURL: URL(string: categories[indexPath.row].image.url)!)
            
                
            return cell
            
        case 2:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MealPlanerDissCollectionCell", for: indexPath) as! MealPlanerDissCollectionCell
//            let product = trendingProducts[indexPath.row]
//
//            cell.trendingImg.af.cancelImageRequest()
//
//            if let urlString = product.defaultVariant?.primaryImage.url,
//               let url = URL(string: urlString) {
//                
//                cell.trendingImg.af.setImage(
//                    withURL: url,
//                    placeholderImage: UIImage(named: "photo"),
//                    imageTransition: .crossDissolve(0.2)
//                )
//            }
//            else {
//                cell.trendingImg.image = UIImage(named: "placeholder")
//            }
//            
//
//            let mrp = product.defaultVariant?.mrp ?? 0
//            let price = Int(product.defaultVariant?.price ?? 0)
//
//            cell.categoryLbl.text = product.category.name
//            cell.nemeLbl.text = product.name
//            cell.priceLbl.text = "DA\(mrp)"
//            cell.mrpLbl.text = "DA\(price)"
//
//            if mrp > price {
//                
//                let attributeString = NSMutableAttributedString(string: "DA\(mrp)")
//                
//                attributeString.addAttribute(
//                    .strikethroughStyle,
//                    value: NSUnderlineStyle.single.rawValue,
//                    range: NSRange(location: 0, length: attributeString.length)
//                )
//                
//                cell.priceLbl.attributedText = attributeString
//                
//                
//            } else {
//                
//                cell.priceLbl.isHidden = true
//            }

            

            return cell

        default:
            return CollectionViewCell()
        }
    }
    
    
    
}

