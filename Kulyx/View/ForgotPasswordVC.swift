//
//  ForgotPasswordVC.swift
//  Kulyx
//
//  Created by bd01 on 15/01/26.
//

import UIKit

class ForgotPasswordVC: UIViewController {

    @IBOutlet var EmalIdTextBox: UITextField!
    @IBOutlet var forgotBtn: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        forgotBtn.font = UIFont(name: "Forum", size: 26)
        
    }


    // MARK: - Navigation
    @IBAction func backBtnClick(_ sender: UIButton) {
        navigationController?.popViewController(animated: true)
    }
    
    
    @IBAction func submitBtn(_ sender: Any) {
        
        print(EmalIdTextBox ?? "")
        forgotPassAPICall(email: EmalIdTextBox.text ?? "")
        
    }
}
