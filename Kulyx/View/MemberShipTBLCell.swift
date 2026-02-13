////
////  MemberShipTBLCell.swift
////  Kulyx
////
////  Created by bd01 on 12/02/26.
////
//
//import UIKit
//
//class MemberShipTBLCell: UITableViewCell {
//
//    @IBOutlet var bgImg: UIImageView!
//    override func awakeFromNib() {
//        super.awakeFromNib()
//        // Initialization code
//    }
//
//    override func setSelected(_ selected: Bool, animated: Bool) {
//        super.setSelected(selected, animated: animated)
//
//        // Configure the view for the selected state
//    }
//    
//}

import UIKit

class MemberShipTBLCell: UITableViewCell {

    @IBOutlet var bgImg: UIImageView!
    
    // 1. Define the gradient layer
    private let gradientLayer = CAGradientLayer()

    override func awakeFromNib() {
        super.awakeFromNib()
        setupGradient()
    }
    
    // 2. Setup the gradient properties
    private func setupGradient() {
        // Customize your colors here (e.g., Transparent to Black)
        gradientLayer.colors = [
            UIColor.clear.cgColor,
            UIColor.black.withAlphaComponent(1.0).cgColor
        ]
        
        // Define direction: Top (0,0) to Bottom (0,1)
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0.0)
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1.0)
        
        // Add it to the image view's layer
        bgImg.layer.addSublayer(gradientLayer)
    }

    // 3. IMPORTANT: Update the frame when the cell layout changes
    override func layoutSubviews() {
        super.layoutSubviews()
        // Ensure the gradient always matches the current size of the image view
        gradientLayer.frame = bgImg.bounds
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
}

