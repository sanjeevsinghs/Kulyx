//
//  LearderBordTBLCell.swift
//  Kulyx
//
//  Created by bd01 on 12/02/26.
//

import UIKit

class LearderBordTBLCell: UITableViewCell {
    
    @IBOutlet var leaderTBL: UITableView!
    override func awakeFromNib() {
        super.awakeFromNib()
        leaderTBL.dataSource = self
        leaderTBL.delegate = self
        
        leaderTBL.sectionHeaderTopPadding = 0
        
        // Initialization code
        leaderTBL.register(UINib(nibName: "LeaderHeaderTBLCell", bundle: nil), forCellReuseIdentifier: "LeaderHeaderTBLCell")
        
        leaderTBL.register(UINib(nibName: "LeadersTBLCell", bundle: nil), forCellReuseIdentifier: "LeadersTBLCell")
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}

extension LearderBordTBLCell: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        6
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let cell = tableView.dequeueReusableCell(withIdentifier: "LeaderHeaderTBLCell") as! LeaderHeaderTBLCell
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "LeadersTBLCell", for: indexPath) as! LeadersTBLCell
        
        return cell
    }
    
}
