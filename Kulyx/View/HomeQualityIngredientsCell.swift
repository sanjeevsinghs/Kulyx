//
//  HomeQualityIngredientsCell.swift
//  Kulyx
//
//  Created by bd01 on 05/02/26.
//

import UIKit

class HomeQualityIngredientsCell: UITableViewCell {

    @IBOutlet var strikeLbl: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        // Source - https://stackoverflow.com/a/13133178
        // Posted by Paresh Navadiya, modified by community. See post 'Timeline' for change history
        // Retrieved 2026-02-05, License - CC BY-SA 4.0

        let attributedText = NSAttributedString(
            string: "$145.00",
            attributes: [.strikethroughStyle: NSUnderlineStyle.single.rawValue]
        )
        strikeLbl.attributedText = attributedText
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
