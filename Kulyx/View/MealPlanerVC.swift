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
    var addFav: WishListRequest?

    override func viewDidLoad() {
        super.viewDidLoad()

        mealPlanerTBL.dataSource = self
        mealPlanerTBL.delegate = self
        
        // Register table view cells
        mealPlanerTBL.register(UINib(nibName: "MealPlanerTypeTBLCell", bundle: nil), forCellReuseIdentifier: "MealPlanerTypeTBLCell")
        mealPlanerTBL.register(UINib(nibName: "DiscoverTBLCell", bundle: nil), forCellReuseIdentifier: "DiscoverTBLCell")
        mealPlanerTBL.register(UINib(nibName: "LMSHeaderTBLCell", bundle: nil), forCellReuseIdentifier: "LMSHeaderTBLCell")
        mealPlanerTBL.register(UINib(nibName: "TrendingThisWeekTBLCell", bundle: nil), forCellReuseIdentifier: "TrendingThisWeekTBLCell")
        mealPlanerTBL.register(UINib(nibName: "MealplanerShopByCategaryTBLCell", bundle: nil), forCellReuseIdentifier: "MealplanerShopByCategaryTBLCell")

        // Load API data
        categaryAPICall()
        trendingProductAPICall()
    }
}

// MARK: - TableView & CollectionView
extension MealPlanerVC: UITableViewDataSource, UITableViewDelegate, UICollectionViewDataSource, UICollectionViewDelegate {

    func numberOfSections(in tableView: UITableView) -> Int { 5 }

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
            cell.TrendingThisWeekCollCell.reloadData()
            return cell

        default: return UITableViewCell()
        }
    }

    // MARK: - COLLECTION VIEW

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
            return indexPath.row == 0
                ? collectionView.dequeueReusableCell(withReuseIdentifier: "MarketFirstCollectionCell", for: indexPath)
                : collectionView.dequeueReusableCell(withReuseIdentifier: "TrendingJobTypeCollectionCell", for: indexPath)

        case 1:
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MealplanerShopByCategaryCollectionCell", for: indexPath) as! MealplanerShopByCategaryCollectionCell
            let category = categories[indexPath.row]
            cell.Nemelbl.text = category.name
            cell.MarketPlanerImage.af.setImage(withURL: URL(string: category.image.url)!)
            return cell

        case 2:

            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: "MealPlanerDissCollectionCell",
                for: indexPath
            ) as! MealPlanerDissCollectionCell

            let product = trendingProducts[indexPath.row]

            // IMAGE
            cell.primeryImageView.af.cancelImageRequest()
            if let urlString = product.defaultVariant?.primaryImage.url,
               let url = URL(string: urlString) {
                cell.primeryImageView.af.setImage(withURL: url)
            } else {
                cell.primeryImageView.image = UIImage(named: "placeholder")
            }

            // NAME & CATEGORY
            cell.brandname.text = product.name
            cell.categoryName.text = product.category.name

            // PRICE & MRP
            let price = Double(product.defaultVariant?.price ?? 0)
            let mrp = Double(product.defaultVariant?.mrp ?? 0)

            cell.mrp.text = "DA\(Int(price))"

            if mrp > price {
                cell.price.isHidden = false
                let attributeString = NSMutableAttributedString(string: "DA\(Int(price))")
                attributeString.addAttribute(
                    .strikethroughStyle,
                    value: NSUnderlineStyle.single.rawValue,
                    range: NSRange(location: 0, length: attributeString.length)
                )
                cell.price.attributedText = attributeString
            } else {
                cell.price.isHidden = true
            }

            // SOLD UNITS
            let soldCount = product.defaultVariant?.soldCount ?? 0
            if soldCount == 0 {
                cell.sholdnitsAndDisscounts.isHidden = true
            } else {
                cell.sholdnitsAndDisscounts.isHidden = false
                cell.sholdnitsAndDisscounts.text = "\(soldCount)k units sold"
            }

            // DISCOUNT / TRENDING LABEL
            if product.defaultVariant?.isOnSale == true {
                cell.discontNewBGView.isHidden = false
                cell.newDicountLbl.text = "\(product.defaultVariant?.saleDetails?.discountPercentage ?? 0)%"
                cell.discontNewBGView.backgroundColor = .systemOrange
            } else if product.defaultVariant?.brand.isTrending == true {
                cell.discontNewBGView.isHidden = false
                cell.newDicountLbl.text = "New"
                cell.discontNewBGView.backgroundColor = .systemGreen
            } else {
                cell.discontNewBGView.isHidden = true
            }

            // REVIEWS
            let totalReviews = product.ratingSummary?.totalReviews ?? 0
            cell.totalReviews.text = "(\(totalReviews))"

            // STARS
            switch product.averageRating {
            case 0:
                cell.fistStar.image = UIImage(systemName: "star")
                cell.secondStar.image = UIImage(systemName: "star")
                cell.thirdStar.image = UIImage(systemName: "star")
                cell.fourthStar.image = UIImage(systemName: "star")
                cell.Fivestar.image = UIImage(systemName: "star")
            case 1:
                cell.fistStar.image = UIImage(systemName: "star.fill")
                cell.secondStar.image = UIImage(systemName: "star")
                cell.thirdStar.image = UIImage(systemName: "star")
                cell.fourthStar.image = UIImage(systemName: "star")
                cell.Fivestar.image = UIImage(systemName: "star")
            case 2:
                cell.fistStar.image = UIImage(systemName: "star.fill")
                cell.secondStar.image = UIImage(systemName: "star.fill")
                cell.thirdStar.image = UIImage(systemName: "star")
                cell.fourthStar.image = UIImage(systemName: "star")
                cell.Fivestar.image = UIImage(systemName: "star")
            case 3:
                cell.fistStar.image = UIImage(systemName: "star.fill")
                cell.secondStar.image = UIImage(systemName: "star.fill")
                cell.thirdStar.image = UIImage(systemName: "star.fill")
                cell.fourthStar.image = UIImage(systemName: "star")
                cell.Fivestar.image = UIImage(systemName: "star")
            case 4:
                cell.fistStar.image = UIImage(systemName: "star.fill")
                cell.secondStar.image = UIImage(systemName: "star.fill")
                cell.thirdStar.image = UIImage(systemName: "star.fill")
                cell.fourthStar.image = UIImage(systemName: "star.fill")
                cell.Fivestar.image = UIImage(systemName: "star")
            case 5:
                cell.fistStar.image = UIImage(systemName: "star.fill")
                cell.secondStar.image = UIImage(systemName: "star.fill")
                cell.thirdStar.image = UIImage(systemName: "star.fill")
                cell.fourthStar.image = UIImage(systemName: "star.fill")
                cell.Fivestar.image = UIImage(systemName: "star.fill")
            default:
                cell.fistStar.image = UIImage(systemName: "star")
                cell.secondStar.image = UIImage(systemName: "star")
                cell.thirdStar.image = UIImage(systemName: "star")
                cell.fourthStar.image = UIImage(systemName: "star")
                cell.Fivestar.image = UIImage(systemName: "star")
            }

            // WISHLIST ICON
            if product.isWished {
                cell.addFavBtnClick.setImage(UIImage(systemName: "heart.fill"), for: .normal)
                cell.addFavBtnClick.tintColor = .orange
            } else {
                cell.addFavBtnClick.setImage(UIImage(systemName: "heart"), for: .normal)
                cell.addFavBtnClick.tintColor = .white
            }

            // BUTTON ACTION
            cell.favButtonTapped = { [weak self] in
                guard let self = self else { return }

                guard let userId = UserTempData.returnValue(.userUniqueId) as? String else {
                    print("User not logged in")
                    return
                }

                let productId = product.id

                if self.trendingProducts[indexPath.row].isWished {
                    self.deletWishListAPI(userId: userId, productId: productId)
                } else {
                    self.wishListAddAPI(userId: userId, productId: productId)
                }

                self.trendingProducts[indexPath.row].isWished.toggle()

                collectionView.reloadItems(at: [indexPath])
            }

            return cell

        default: return UICollectionViewCell()
        }
    }
}

