//
//  MealPlanerDissCollectionCell.swift
//  Kulyx
//
//  Created by bd01 on 18/02/26.
//

import UIKit

class MealPlanerDissCollectionCell: UICollectionViewCell {
    @IBOutlet var addFavBtnClick: UIButton!
    @IBOutlet var likeImg: UIImageView!
    @IBOutlet var newDicountLbl: UILabel!
    
    @IBOutlet var discontNewBGView: UIView!
    @IBOutlet var price: UILabel!
    @IBOutlet var mrp: UILabel!
    @IBOutlet var Fivestar: UIImageView!
    @IBOutlet var fourthStar: UIImageView!
    @IBOutlet var thirdStar: UIImageView!
    @IBOutlet var secondStar: UIImageView!
    @IBOutlet var fistStar: UIImageView!
    @IBOutlet var totalReviews: UILabel!
    @IBOutlet var brandname: UILabel!
    @IBOutlet var sholdnitsAndDisscounts: UILabel!
    @IBOutlet var categoryName: UILabel!
    @IBOutlet var primeryImageView: UIImageView!
    
    var favButtonTapped: (() -> Void)?
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        discontNewBGView.layer.maskedCorners = [
            //.layerMinXMinYCorner, // top-left
           // .layerMaxXMinYCorner,  // top-right
            .layerMaxXMaxYCorner,
            .layerMaxXMinYCorner
        ]
    }
    @IBAction func favaddAction(_ sender: Any) {
        
        favButtonTapped?()
        
    }
    
}
