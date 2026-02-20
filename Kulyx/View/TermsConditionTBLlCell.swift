//
//  TermsConditionTBLlCell.swift
//  Kulyx
//
//  Created by bd01 on 20/02/26.
//

import UIKit
class TermsConditionTBLlCell: UITableViewCell {
    
    @IBOutlet var lbl: UIButton!
    @IBOutlet var checkBoxBtn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupTermsButton()
    }

    func setupTermsButton() {
        
        let text = "I agree to our Terms and Privacy Policy"
        
        let attributedString = NSMutableAttributedString(
            string: text,
            attributes: [
                .foregroundColor: UIColor.colorTextHeadT,
                .font: UIFont.systemFont(ofSize: 13)
            ]
        )
        
        let termsRange = (text as NSString).range(of: "Terms")
        if termsRange.location != NSNotFound {
            attributedString.addAttributes([
                .foregroundColor: UIColor.orangeColorDark,
                .font: UIFont.boldSystemFont(ofSize: 13)
            ], range: termsRange)
        }
        
        let privacyRange = (text as NSString).range(of: "Privacy Policy")
        if privacyRange.location != NSNotFound {
            attributedString.addAttributes([
                .foregroundColor: UIColor.orangeColorDark,
                .font: UIFont.boldSystemFont(ofSize: 13)
            ], range: privacyRange)
        }
        
        // ✅ THIS WAS MISSING
        lbl.setAttributedTitle(attributedString, for: .normal)
        lbl.setAttributedTitle(attributedString, for: .highlighted)
        
        lbl.contentHorizontalAlignment = .left
    }
}
