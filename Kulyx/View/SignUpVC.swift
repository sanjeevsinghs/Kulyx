//
//  SignUpVC.swift
//  Kulyx
//
//  Created by bd01 on 20/02/26.
//

import UIKit

class SignUpVC: UIViewController {

    @IBOutlet var signUpTBLView: UITableView!
    
    var fullName: String = ""
    var firstName: String = ""
    var lastName: String = ""
    var email: String = ""
    var phoneNo:String = ""
    var pass:String = ""
    var confPass:String = ""
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        signUpTBLView.dataSource = self
        signUpTBLView.delegate = self
        
        signUpTBLView.register(UINib(nibName: "LoginBgImgAndTypeTBlCell", bundle: nil), forCellReuseIdentifier: "LoginBgImgAndTypeTBlCell")
        signUpTBLView.register(UINib(nibName: "TextBoxTypeAndTxtBoxTBLCell", bundle: nil), forCellReuseIdentifier: "TextBoxTypeAndTxtBoxTBLCell")
        signUpTBLView.register(UINib(nibName: "PassTxtBoxTBLCell", bundle: nil), forCellReuseIdentifier: "PassTxtBoxTBLCell")
        signUpTBLView.register(UINib(nibName: "TermsConditionTBLlCell", bundle: nil), forCellReuseIdentifier: "TermsConditionTBLlCell")
        signUpTBLView.register(UINib(nibName: "ButtonTBLCell", bundle: nil), forCellReuseIdentifier: "ButtonTBLCell")
        signUpTBLView.register(UINib(nibName: "LoginSignUPageBtnCell", bundle: nil), forCellReuseIdentifier: "LoginSignUPageBtnCell")
        signUpTBLView.register(UINib(nibName: "SignupAndLoginWithOtherTBLCell", bundle: nil), forCellReuseIdentifier: "SignupAndLoginWithOtherTBLCell")
        
        
        
    }


}

extension SignUpVC : UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 10
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.row {
        case 0:
            let cell = tableView.dequeueReusableCell(withIdentifier: "LoginBgImgAndTypeTBlCell", for: indexPath) as! LoginBgImgAndTypeTBlCell
            cell.typelbl.text = "Sign up"
            cell.TypeDesciLbl.text = "Let’s get you all st up so you can access your personal account."
            return cell
        case 1:
            let cell = tableView.dequeueReusableCell(withIdentifier: "TextBoxTypeAndTxtBoxTBLCell", for: indexPath) as! TextBoxTypeAndTxtBoxTBLCell
            cell.txtBoxTypeLbl.text = "Name"
            cell.txtBox.placeholder = "Enter your First name"
            
            cell.textChangedCallBack = { [ weak self] text in
                guard let self = self else {return}
                self.fullName = text
                let parts = text.split(separator: " ")
                self.firstName = parts.count > 0 ? String(parts[0]) : ""
                self.lastName = parts.count > 1 ? String(parts[1]): ""
                
            }
            
            return cell
        case 2:
            let cell = tableView.dequeueReusableCell(withIdentifier: "TextBoxTypeAndTxtBoxTBLCell", for: indexPath) as! TextBoxTypeAndTxtBoxTBLCell
            cell.txtBoxTypeLbl.text = "Email Addrres"
            cell.txtBox.placeholder = "john.doe@gmail.com"
            
            cell.textChangedCallBack = { [weak self] text in
            
                self?.email = text
                
            }
            
            return cell
        case 3:
            let cell = tableView.dequeueReusableCell(withIdentifier: "TextBoxTypeAndTxtBoxTBLCell", for: indexPath) as! TextBoxTypeAndTxtBoxTBLCell
            cell.txtBoxTypeLbl.text = "Phone Number"
            cell.txtBox.placeholder = "Enter Mobile Number"
            
            cell.textChangedCallBack = { [weak self] text in
            
                self?.phoneNo = text
                
            }
            
            return cell
        case 4:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PassTxtBoxTBLCell", for: indexPath) as! PassTxtBoxTBLCell
            cell.passTypeLbl.text = "New Password"
            cell.txtBox.placeholder = "Enter New Password"
            
            cell.textChangedCallBack = {[weak self] text in
            
                self?.pass = text
                
            }
            
            return cell
        case 5:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PassTxtBoxTBLCell", for: indexPath) as! PassTxtBoxTBLCell
            cell.passTypeLbl.text = "Confirm New Password"
            cell.txtBox.placeholder = "Enter New Password again"
            
            cell.textChangedCallBack = {[weak self] text in
            
                self?.confPass = text
                
            }
            
            return cell
        case 6:
            let cell = tableView.dequeueReusableCell(withIdentifier: "TermsConditionTBLlCell", for: indexPath) as! TermsConditionTBLlCell
            
            return cell
            
        case 7:
            let cell = tableView.dequeueReusableCell(withIdentifier: "ButtonTBLCell", for: indexPath) as! ButtonTBLCell
            cell.Btn.setTitle("Create Account", for: .normal)
            cell.signUpCallBack = { [weak self] in
                guard let self = self else { return }
                
                if  self.firstName.isEmpty ||
                    self.email.isEmpty ||
                    self.phoneNo.isEmpty ||
                    self.pass.isEmpty {

                            print("Fill all fields")
                            return
                        }
                
                
                if self.pass != self.confPass {
                            print("Password not match")
                            return
                        }
                
                signUpApiCall(
                            email: self.email,
                            username: self.email,
                            password: self.pass,
                            firstName: self.firstName,
                            lastName: self.lastName,
                            phone: self.phoneNo,
                            profileImage: ""
                        )
                SignUpEmailVerifyAPICall(email: self.email)
//                let vc = VerifyVC(nibName: "VerifyVC", bundle: nil)
//                vc.forSignUp = true
//                vc.emailIDForSignUp = self.email
                
                
//                DispatchQueue.main.asyncAfter(deadline: .now() + 10) {
//                    self.navigationController?.pushViewController(vc, animated: true)
                
                
//                signUpApiCall(email: "a00bhay00ss@gmail.com", username: "sanjeevsinghas",password: "sanjeevsingh9517@", firstName: "sanjeev", lastName: "singh", phone: "987654121", profileImage: "")

            }

            return cell
        case 8:
            let cell = tableView.dequeueReusableCell(withIdentifier: "LoginSignUPageBtnCell", for: indexPath) as! LoginSignUPageBtnCell
            cell.callBack = { [weak self] in
                    guard let self = self else { return }
                    
                
                
                let vc = LoginVC(nibName: "LoginVC", bundle: nil)
                    self.navigationController?.pushViewController(vc, animated: true)
                
                }
            return cell
        case 9:
            let cell = tableView.dequeueReusableCell(withIdentifier: "SignupAndLoginWithOtherTBLCell", for: indexPath) as! SignupAndLoginWithOtherTBLCell
            return cell
        default:
            return UITableViewCell()
        }
    }
    
    
}
