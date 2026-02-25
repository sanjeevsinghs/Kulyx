//
//  ForgotPassVC.swift
//  Kulyx
//
//  Created by bd01 on 23/02/26.
//

import UIKit

class ResetPassVC: UIViewController {
    @IBOutlet var ConfPassTxt: UITextField!
    
    @IBOutlet var NrePassTxt: UITextField!
    
    
    
    var emailId:String = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

    @IBAction func forgotBtnAction(_ sender: Any) {
        
        resetPassApiCall(Email: emailId, newPas: NrePassTxt.text ?? "", confPass: ConfPassTxt.text ?? "")
        
    }
    
}
