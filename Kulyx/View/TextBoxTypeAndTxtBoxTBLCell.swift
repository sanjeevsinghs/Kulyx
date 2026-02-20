//
//  TextBoxTypeAndTxtBoxTBLCell.swift
//  Kulyx
//
//  Created by bd01 on 20/02/26.
//

import UIKit

class TextBoxTypeAndTxtBoxTBLCell: UITableViewCell {
    @IBOutlet var txtBox: UITextField!
    @IBOutlet var txtBoxTypeLbl: UILabel!
    
    var textChangedCallBack:((String)->())?
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        txtBox.addAction(UIAction(handler: { [weak self] _ in
            guard let self = self else { return }
            self.textChangedCallBack?(self.txtBox.text ?? "")
        
        }), for: .editingChanged)
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
