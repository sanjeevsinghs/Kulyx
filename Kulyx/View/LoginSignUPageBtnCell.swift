//
//  LoginSignUPageBtnCell.swift
//  Kulyx
//
//  Created by bd01 on 20/02/26.
//

import UIKit

class LoginSignUPageBtnCell: UITableViewCell {

    
    @IBOutlet var Btn: UIButton!
    var callBack:(()->())?
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        setupSignUpLabel()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    func setupSignUpLabel() {
        let text = "Already have an account? Login"
        
        let attributedString = NSMutableAttributedString(
            string: text,
            attributes: [
                .foregroundColor: UIColor.colorTextHeadT,
                .font: UIFont.systemFont(ofSize: 14)
            ]
        )
        
        let signUpRange = (text as NSString).range(of: "Login")
        
        if signUpRange.location != NSNotFound {
            attributedString.addAttributes([
                .foregroundColor: UIColor.orangeColorDark,
                .font: UIFont.boldSystemFont(ofSize: 14)
            ], range: signUpRange)
        }
        
        Btn.setAttributedTitle(attributedString, for: .normal)
    }
    
    @IBAction func BtnAction(_ sender: Any) {
        callBack?()
    }
}
