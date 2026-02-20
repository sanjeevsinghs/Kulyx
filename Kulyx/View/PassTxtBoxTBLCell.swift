//
//  PassTxtBoxTBLCell.swift
//  Kulyx
//
//  Created by bd01 on 20/02/26.
//

import UIKit

class PassTxtBoxTBLCell: UITableViewCell {
    @IBOutlet var passShowHideBtn: UIButton!
    @IBOutlet var passTypeLbl: UILabel!
    @IBOutlet var txtBox: UITextField!
    
    var textChangedCallBack:((String)->(Void))?
    private var isPasswordVisible = false
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        txtBox.isSecureTextEntry = true
        txtBox.addAction(UIAction(handler: { [weak self] _ in
            guard let self = self else {return}
            self.textChangedCallBack?(self.txtBox.text ?? "")
        }), for: .editingChanged)
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func showHideAction(_ sender: Any) {
        // toggle state
                isPasswordVisible.toggle()

                // hide / unhide password
                txtBox.isSecureTextEntry = !isPasswordVisible

                // optional: change icon
                if isPasswordVisible {
                    passShowHideBtn.setImage(UIImage(systemName: "eye"), for: .normal)
                } else {
                    passShowHideBtn.setImage(UIImage(systemName: "eye.slash"), for: .normal)
                }
    }
}
