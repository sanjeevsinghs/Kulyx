////
////  MealPlanerVC.swift
////  Kulyx
////
////  Created by bd01 on 12/02/26.
////
//
//import UIKit
//import AlamofireImage
//
//class MealPlanerVC: UIViewController {
//
//    @IBOutlet var mealPlanerTBL: UITableView!
//    
//    var trendingProducts:[Product] = []
//    var categories: [Category] = []
//    var addFav:[WishListRequest] = []
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//
//       
//        
//        mealPlanerTBL.dataSource = self
//        mealPlanerTBL.delegate = self
//        
//        mealPlanerTBL.register(UINib(nibName: "MealPlanerTypeTBLCell", bundle: nil), forCellReuseIdentifier: "MealPlanerTypeTBLCell")
//
//        mealPlanerTBL.register(UINib(nibName: "DiscoverTBLCell", bundle: nil), forCellReuseIdentifier: "DiscoverTBLCell")
//        
//        mealPlanerTBL.register(UINib(nibName: "LMSHeaderTBLCell", bundle: nil), forCellReuseIdentifier: "LMSHeaderTBLCell")
//
//        mealPlanerTBL.register(UINib(nibName: "TrendingThisWeekTBLCell", bundle: nil), forCellReuseIdentifier: "TrendingThisWeekTBLCell")
//
//        mealPlanerTBL.register(UINib(nibName: "MealplanerShopByCategaryTBLCell", bundle: nil), forCellReuseIdentifier: "MealplanerShopByCategaryTBLCell")
//
//        categaryAPICall()
//        trendingProductAPICall()
//        
//    }
//    
//
//    
//
//}
//
//extension MealPlanerVC: UITableViewDataSource, UITableViewDelegate, UICollectionViewDataSource, UICollectionViewDelegate {
//    
//    //tblview
//    //number Of Sectins
//    
//    func numberOfSections(in tableView: UITableView) -> Int {
//        return 5
//    }
//    
//    //tblview
//    //number of row
//    
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        switch section {
//        case 0:
//            return 1
//        case 1:
//            return 1
//        case 2:
//            return 2
//        case 3:
//            return 2
//        case 4:
//            return 2
//        default:
//            return 0
//        }
//    }
//    
//    //tblview
//    //cells
//    
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        switch indexPath.section {
//        case 0:
//            let cell = tableView.dequeueReusableCell(withIdentifier: "MealPlanerTypeTBLCell", for: indexPath) as! MealPlanerTypeTBLCell
//            cell.MealplanerFirstCollView.dataSource = self
//            cell.MealplanerFirstCollView.delegate = self
//            cell.MealplanerFirstCollView.tag = 0
//            cell.MealplanerFirstCollView.register(UINib(nibName: "MarketFirstCollectionCell", bundle: nil), forCellWithReuseIdentifier: "MarketFirstCollectionCell")
//           
//            cell.MealplanerFirstCollView.register(UINib(nibName: "TrendingJobTypeCollectionCell", bundle: nil), forCellWithReuseIdentifier: "TrendingJobTypeCollectionCell")
//
//            return cell
//            
////            let cell = tableView.dequeueReusableCell(withIdentifier: "MarketFirstCell", for: indexPath) as! MarketFirstCell
////            cell.MarketFirstCollectionCell.dataSource = self
////            cell.MarketFirstCollectionCell.delegate = self
////            cell.MarketFirstCollectionCell.tag = 0
////            cell.MarketFirstCollectionCell.register(UINib(nibName: "MarketFirstCollectionCell", bundle: nil), forCellWithReuseIdentifier: "MarketFirstCollectionCell")
////            return cell
//        case 1 :
//            let cell = tableView.dequeueReusableCell(withIdentifier: "DiscoverTBLCell", for: indexPath) as! DiscoverTBLCell
//            return cell
//            
//            case 2 :
//                
//            if indexPath.row == 0{
//                let cell = tableView.dequeueReusableCell(withIdentifier: "LMSHeaderTBLCell", for: indexPath) as! LMSHeaderTBLCell
//            cell.lbl.text = "Shop by Categories"
//            cell.btn.isHidden = true
//                return cell
//            } else {
//                let cell = tableView.dequeueReusableCell(withIdentifier: "MealplanerShopByCategaryTBLCell", for: indexPath) as!
//                MealplanerShopByCategaryTBLCell
//                cell.MealplanerShopByCategaryCollectionView.dataSource = self
//                            cell.MealplanerShopByCategaryCollectionView.delegate = self
//                            cell.MealplanerShopByCategaryCollectionView.tag = 1
//                            cell.MealplanerShopByCategaryCollectionView.reloadData()
//                            cell.MealplanerShopByCategaryCollectionView.register(UINib(nibName: "MealplanerShopByCategaryCollectionCell", bundle: nil), forCellWithReuseIdentifier: "MealplanerShopByCategaryCollectionCell")
//
//                return cell
//            }
//            
//        case 3 :
//            
//        if indexPath.row == 0{
//            let cell = tableView.dequeueReusableCell(withIdentifier: "LMSHeaderTBLCell", for: indexPath) as! LMSHeaderTBLCell
//        cell.lbl.text = "Trending This Weak (9)"
//        cell.btn.isHidden = false
//            return cell
//        } else {
//            let cell = tableView.dequeueReusableCell(withIdentifier: "TrendingThisWeekTBLCell", for: indexPath) as!
//            TrendingThisWeekTBLCell
//            cell.TrendingThisWeekCollCell.dataSource = self
//                        cell.TrendingThisWeekCollCell.delegate = self
//                        cell.TrendingThisWeekCollCell.tag = 2
//                        cell.TrendingThisWeekCollCell.reloadData()
//                        cell.TrendingThisWeekCollCell.register(UINib(nibName: "MealPlanerDissCollectionCell", bundle: nil), forCellWithReuseIdentifier: "MealPlanerDissCollectionCell")
//            return cell
//        }
//        case 4 :
//            
//        if indexPath.row == 0{
//            let cell = tableView.dequeueReusableCell(withIdentifier: "LMSHeaderTBLCell", for: indexPath) as! LMSHeaderTBLCell
//        cell.lbl.text = "Grocery & Kitchen"
//        cell.btn.isHidden = false
//            return cell
//        } else {
//            let cell = tableView.dequeueReusableCell(withIdentifier: "TrendingThisWeekTBLCell", for: indexPath) as!
//            TrendingThisWeekTBLCell
//            cell.TrendingThisWeekCollCell.dataSource = self
//                        cell.TrendingThisWeekCollCell.delegate = self
//                        cell.TrendingThisWeekCollCell.tag = 2
//                        cell.TrendingThisWeekCollCell.register(UINib(nibName: "MealPlanerDissCollectionCell", bundle: nil), forCellWithReuseIdentifier: "MealPlanerDissCollectionCell")
//            return cell
//        }
//            
//        default:
//            return UITableViewCell()
//        }
//        
//    }
//    
//    
//    
//    // collectionview
//    //number of items
//    
//    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
//        switch collectionView.tag {
//        case 0:
//            return 8
//        case 1:
//            return categories.count
//        case 2:
//            return trendingProducts.count
//        default:
//            return 0
//        }
//    }
//    
//    //collectionview
//    // cells
//    
//    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
//        switch collectionView.tag {
//                case 0:
//            if indexPath.row == 0{
//                
//                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MarketFirstCollectionCell", for: indexPath) as! MarketFirstCollectionCell
//                
//                return cell
//            }else{
//                
//                let cell =  collectionView.dequeueReusableCell(withReuseIdentifier: "TrendingJobTypeCollectionCell", for: indexPath) as! TrendingJobTypeCollectionCell
//                return cell
//            
//            }
//        case 1:
//            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MealplanerShopByCategaryCollectionCell", for: indexPath) as! MealplanerShopByCategaryCollectionCell
//            
//            cell.Nemelbl.text = categories[indexPath.row].name
//            cell.MarketPlanerImage.af.setImage(withURL: URL(string: categories[indexPath.row].image.url)!)
//            
//                
//            return cell
//            
//        case 2:
//            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MealPlanerDissCollectionCell", for: indexPath) as! MealPlanerDissCollectionCell
//            let product = trendingProducts[indexPath.row]
//
//            cell.primeryImageView.af.cancelImageRequest()
//
//            if let urlString = product.defaultVariant?.primaryImage.url,
//               let url = URL(string: urlString) {
//                
//                cell.primeryImageView.af.setImage(
//                    withURL: url,
//                    placeholderImage: UIImage(named: "photo"),
//                    imageTransition: .crossDissolve(0.2)
//                )
//            }
//            else {
//                cell.primeryImageView.image = UIImage(named: "placeholder")
//            }
//            
//
//            let mrp = product.defaultVariant?.mrp ?? 0
//            let price = Int(product.defaultVariant?.price ?? 0)
//            let sholdCount = product.defaultVariant?.soldCount ?? 0
//            let averageRating = product.averageRating
//            
//            if product.defaultVariant?.isOnSale == true{
//                cell.discontNewBGView.isHidden = false
//                cell.newDicountLbl.text = "\(product.defaultVariant?.saleDetails?.discountPercentage ?? 0)%"
//                cell.discontNewBGView.backgroundColor = .systemOrange
//            }else if product.defaultVariant?.brand.isTrending == true{
//                cell.discontNewBGView.isHidden = false
//                cell.newDicountLbl.text = "New"
//                cell.discontNewBGView.backgroundColor = .systemGreen
//            } else {
//                cell.discontNewBGView.isHidden = true
//            }
//        
//            cell.categoryName.text = product.category.name
//            cell.brandname.text = product.name
//            cell.price.text = "DA\(mrp)"
//            cell.mrp.text = "DA\(price)"
//            cell.totalReviews.text = "(\(product.ratingSummary?.totalReviews ?? 0))"
//            
//            switch averageRating {
//            case 0:
//                cell.fistStar.image = UIImage(systemName: "star")
//                cell.secondStar.image = UIImage(systemName: "star")
//                cell.thirdStar.image = UIImage(systemName: "star")
//                cell.fourthStar.image = UIImage(systemName: "star")
//                cell.Fivestar.image = UIImage(systemName: "star")
//            case 1:
//                cell.fistStar.image = UIImage(systemName: "star.fill")
//                cell.secondStar.image = UIImage(systemName: "star")
//                cell.thirdStar.image = UIImage(systemName: "star")
//                cell.fourthStar.image = UIImage(systemName: "star")
//                cell.Fivestar.image = UIImage(systemName: "star")
//            case 2:
//                cell.fistStar.image = UIImage(systemName: "star.fill")
//                cell.secondStar.image = UIImage(systemName: "star.fill")
//                cell.thirdStar.image = UIImage(systemName: "star")
//                cell.fourthStar.image = UIImage(systemName: "star")
//                cell.Fivestar.image = UIImage(systemName: "star")
//            case 3:
//                cell.fistStar.image = UIImage(systemName: "star.fill")
//                cell.secondStar.image = UIImage(systemName: "star.fill")
//                cell.thirdStar.image = UIImage(systemName: "star.fill")
//                cell.fourthStar.image = UIImage(systemName: "star")
//                cell.Fivestar.image = UIImage(systemName: "star")
//            case 4:
//                cell.fistStar.image = UIImage(systemName: "star.fill")
//                cell.secondStar.image = UIImage(systemName: "star.fill")
//                cell.thirdStar.image = UIImage(systemName: "star.fill")
//                cell.fourthStar.image = UIImage(systemName: "star.fill")
//                cell.Fivestar.image = UIImage(systemName: "star")
//            case 5:
//                cell.fistStar.image = UIImage(systemName: "star.fill")
//                cell.secondStar.image = UIImage(systemName: "star.fill")
//                cell.thirdStar.image = UIImage(systemName: "star.fill")
//                cell.fourthStar.image = UIImage(systemName: "star.fill")
//                cell.Fivestar.image = UIImage(systemName: "star.fill")
//            default:
//                cell.fistStar.image = UIImage(systemName: "star")
//                cell.secondStar.image = UIImage(systemName: "star")
//                cell.thirdStar.image = UIImage(systemName: "star")
//                cell.fourthStar.image = UIImage(systemName: "star")
//                cell.Fivestar.image = UIImage(systemName: "star")
//            }
//            
//            if sholdCount == 0{
//                cell.sholdnitsAndDisscounts.isHidden = true
//            } else {
//                cell.sholdnitsAndDisscounts.isHidden = false
//                cell.sholdnitsAndDisscounts.text = "\(sholdCount)k units sold"
//            }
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
//                cell.price.attributedText = attributeString
//                
//                
//            } else {
//                
//                cell.price.isHidden = true
//            }
//
//            cell.favButtonTapped = { [weak self] in
//                
//                guard let self = self else { return }
//                
//                guard let userId = UserTempData.returnValue(.userUniqueId) as? String else {
//                    print("User not logged in")
//                    return
//                }
//                
//                let productId = product.id
//                
//                print("UserId:", userId)
//                print("ProductId:", productId)
//                self.wishListAddAPI(userId: userId, productId: productId)
//                
//                
//                // ✅ update local model FIRST
//                self.trendingProducts[indexPath.row].isWished.toggle()
//                
//                let updatedProduct = self.trendingProducts[indexPath.row]
//                
//                
//                // ✅ update UI instantly
//                if updatedProduct.isWished {
//                    
//                    cell.addFavBtnClick.setImage(
//                        UIImage(systemName: "heart.fill")?.withRenderingMode(.alwaysTemplate),
//                        for: .normal
//                    )
//                    cell.addFavBtnClick.tintColor = .orange
//                    
//                } else {
//                    
//                    cell.addFavBtnClick.setImage(
//                        UIImage(systemName: "heart")?.withRenderingMode(.alwaysTemplate),
//                        for: .normal
//                    )
//                    cell.addFavBtnClick.tintColor = .white
//                    
//                }
//                
//                
//                // ✅ OPTIONAL (recommended) reload only this collection item
//                collectionView.reloadItems(at: [indexPath])
//                
//                
//                // ✅ BEST: refresh from server after 1 sec
//                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
//                    
//                    self.trendingProductAPICall()
//                    
//                }
//                
//            }
//            
//
//            return cell
//
//        default:
//            return CollectionViewCell()
//        }
//    }
//    
//    
//    
//}
//


//
//  MealPlanerVC.swift
//  Kulyx
//

import UIKit
import AlamofireImage

class MealPlanerVC: UIViewController {

    @IBOutlet var mealPlanerTBL: UITableView!
    
    var trendingProducts:[Product] = []
    var categories: [Category] = []
    var addFav:WishListRequest?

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
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 5
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0,1: return 1
        case 2,3,4: return 2
        default: return 0
        }
    }
    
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

        case 1:
            return tableView.dequeueReusableCell(withIdentifier: "DiscoverTBLCell", for: indexPath)

        case 2:

            if indexPath.row == 0 {
                let cell = tableView.dequeueReusableCell(withIdentifier: "LMSHeaderTBLCell", for: indexPath) as! LMSHeaderTBLCell
                cell.lbl.text = "Shop by Categories"
                cell.btn.isHidden = true
                return cell
            }

            let cell = tableView.dequeueReusableCell(withIdentifier: "MealplanerShopByCategaryTBLCell", for: indexPath) as! MealplanerShopByCategaryTBLCell
            
            cell.MealplanerShopByCategaryCollectionView.dataSource = self
            cell.MealplanerShopByCategaryCollectionView.delegate = self
            cell.MealplanerShopByCategaryCollectionView.tag = 1
            
            cell.MealplanerShopByCategaryCollectionView.register(UINib(nibName: "MealplanerShopByCategaryCollectionCell", bundle: nil), forCellWithReuseIdentifier: "MealplanerShopByCategaryCollectionCell")
            
            cell.MealplanerShopByCategaryCollectionView.reloadData()
            
            return cell

        case 3,4:

            if indexPath.row == 0 {
                let cell = tableView.dequeueReusableCell(withIdentifier: "LMSHeaderTBLCell", for: indexPath) as! LMSHeaderTBLCell
                
                cell.lbl.text = indexPath.section == 3 ? "Trending This Week" : "Grocery & Kitchen"
                cell.btn.isHidden = false
                
                return cell
            }

            let cell = tableView.dequeueReusableCell(withIdentifier: "TrendingThisWeekTBLCell", for: indexPath) as! TrendingThisWeekTBLCell
            
            cell.TrendingThisWeekCollCell.dataSource = self
            cell.TrendingThisWeekCollCell.delegate = self
            cell.TrendingThisWeekCollCell.tag = 2
            
            cell.TrendingThisWeekCollCell.register(UINib(nibName: "MealPlanerDissCollectionCell", bundle: nil), forCellWithReuseIdentifier: "MealPlanerDissCollectionCell")
            
//            cell.TrendingThisWeekCollCell.reloadData()
            
            return cell

        default:
            return UITableViewCell()
        }
    }

    // MARK: COLLECTION VIEW

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {

        switch collectionView.tag {
        case 0: return 8
        case 1: return categories.count
        case 2: return trendingProducts.count
        default: return 0
        }
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        switch collectionView.tag {

        case 0:

            if indexPath.row == 0 {
                return collectionView.dequeueReusableCell(withReuseIdentifier: "MarketFirstCollectionCell", for: indexPath)
            }

            return collectionView.dequeueReusableCell(withReuseIdentifier: "TrendingJobTypeCollectionCell", for: indexPath)


        case 1:

            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MealplanerShopByCategaryCollectionCell", for: indexPath) as! MealplanerShopByCategaryCollectionCell

            let category = categories[indexPath.row]

            cell.Nemelbl.text = category.name
            cell.MarketPlanerImage.af.setImage(withURL: URL(string: category.image.url)!)

            return cell


        case 2:

            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MealPlanerDissCollectionCell", for: indexPath) as! MealPlanerDissCollectionCell

            let product = trendingProducts[indexPath.row]

            // IMAGE
            cell.primeryImageView.af.cancelImageRequest()

            if let urlString = product.defaultVariant?.primaryImage.url,
               let url = URL(string: urlString) {

                cell.primeryImageView.af.setImage(withURL: url)

            } else {
                cell.primeryImageView.image = UIImage(named: "placeholder")
            }


            // ⭐⭐⭐ IMPORTANT FIX — ALWAYS SET FROM API MODEL
            if product.isWished {

                cell.addFavBtnClick.setImage(
                    UIImage(systemName: "heart.fill"),
                    for: .normal
                )

                cell.addFavBtnClick.tintColor = .orange

            } else {

                cell.addFavBtnClick.setImage(
                    UIImage(systemName: "heart"),
                    for: .normal
                )

                cell.addFavBtnClick.tintColor = .white
            }


            // BUTTON CLICK
            cell.favButtonTapped = { [weak self] in
                
                guard let self = self else { return }
                
                guard let userId = UserTempData.returnValue(.userUniqueId) as? String else {
                    print("User not logged in")
                    return
                }
                
                let productId = product.id
                
                let isCurrentlyWished = self.trendingProducts[indexPath.row].isWished
                
                
                if isCurrentlyWished {
                    
                    // ✅ DELETE API CALL
                    self.deletWishListAPI(
                        userId: userId,
                        productId: productId
                    )
                    
                } else {
                    
                    // ✅ ADD API CALL
                    self.wishListAddAPI(
                        userId: userId,
                        productId: productId
                    )
                }
                print(productId)
                
                
                // ✅ UPDATE MODEL
                self.trendingProducts[indexPath.row].isWished.toggle()
                
                
                // ✅ UPDATE UI
                collectionView.reloadItems(at: [indexPath])
            }


            return cell

        default:
            return UICollectionViewCell()
        }
    }
}
