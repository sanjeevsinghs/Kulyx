//
//  marketTblSecondCell.swift
//  Kulyx
//
//  Created by bd01 on 06/02/26.
//

import UIKit

class marketTblSecondCell: UITableViewCell {

    @IBOutlet var liniarProgressView: UIProgressView!
    @IBOutlet var progresView: CirclarProgresBar!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        let cg = CirclarProgresBar(frame: CGRect(x: (progresView.bounds.width - 80.0) / 2, y: 8.0, width: 80.0, height: 80.0))
        cg.trackColor = UIColor.systemGray3
        cg.progressColor = UIColor.orangeColorDark
        
        cg.tag = 1
        self.progresView.addSubview(cg)
//        cg.center = self.progresView.center
        // Initialization code
        
        self.perform(#selector(animateProgress), with: nil, afterDelay: 2.0)
//        liniarProgressView.setProgressWithAnimation(duration: 1.0, value: 0.7)
    }

    @objc func animateProgress(){
        let cG = self.progresView.viewWithTag(1) as! CirclarProgresBar
        cG.setProgressWithAnimation(duration: 1.0, value: 0.7)
        
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
