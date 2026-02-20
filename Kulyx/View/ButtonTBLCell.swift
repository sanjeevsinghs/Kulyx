//
//  ButtonTBLCell.swift
//  Kulyx
//
//  Created by bd01 on 20/02/26.
//

import UIKit

class ButtonTBLCell: UITableViewCell {
    @IBOutlet var Btn: UIButton!
    var signUpCallBack:(()->())?
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    @IBAction func signUpActionBtn(_ sender: Any) {
        signUpCallBack?()
    }
    
}
