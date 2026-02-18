//
//  SaifProfileCollectionCell.swift
//  Kulyx
//
//  Created by bd01 on 13/02/26.
//

import UIKit

class SaifProfileCollectionCell: UICollectionViewCell {
    
    
    
    
    
    @IBOutlet var fiveStarImg: UIImageView!
    
    @IBOutlet var fourthStarImg: UIImageView!
    @IBOutlet var thridStarImg: UIImageView!
    
    @IBOutlet var secondStarImg: UIImageView!
    @IBOutlet var firstStarImg: UIImageView!
    
    @IBOutlet var trendingImg: UIImageView!
    @IBOutlet var nemeLbl: UILabel!
    @IBOutlet var categoryLbl: UILabel!
    @IBOutlet var priceLbl: UILabel!
    
    @IBOutlet var avrageRatingLbl: UILabel!
    @IBOutlet var mrpLbl: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}
