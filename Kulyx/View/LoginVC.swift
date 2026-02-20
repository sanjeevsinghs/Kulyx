//
//  LoginVC.swift
//  Kulyx
//
//  Created by bd01 on 14/01/26.
//

import UIKit

class LoginVC: UIViewController {
    
    @IBOutlet var passwordTxtBox: UITextField!
    @IBOutlet var emailTxtBox: UITextField!
    @IBOutlet var forgotBtn: UIButton!
    @IBOutlet var loginBtnSecondLbl: UIButton!
    
    @IBOutlet var loginBtn: UIButton!
    @IBOutlet var loginSecondLbl: UILabel!
    @IBOutlet var forgotPassLbl: UILabel!
    @IBOutlet var orSignupwithLbl: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        forgotPassLbl.font = UIFont(name: "Roboto-Medium", size: 15)
        loginSecondLbl.font = UIFont(name: "Roboto-Regular", size: 15)
        
        
        loginBtn.setTitle("Login", for: .normal)
//        loginBtn.setTitleColor(.systemBackground, for: .normal)
        loginBtn.titleLabel?.font = UIFont(name: "Forum-Regular", size: 22)
        
        orSignupwithLbl.font = UIFont(name: "Roboto-Medium", size: 15)
        
        setupSignUpLabel()
        
    }
    
    func setupSignUpLabel() {
        let text = "Don’t have an account? Sign up"
        
        let attributedString = NSMutableAttributedString(
            string: text,
            attributes: [
                .foregroundColor: UIColor.colorTextHeadT,
                .font: UIFont.systemFont(ofSize: 14)
            ]
        )
        
        let signUpRange = (text as NSString).range(of: "Sign up")
        
        if signUpRange.location != NSNotFound {
            attributedString.addAttributes([
                .foregroundColor: UIColor.orangeColorDark,
                .font: UIFont.boldSystemFont(ofSize: 14)
            ], range: signUpRange)
        }
        
        loginBtnSecondLbl.setAttributedTitle(attributedString, for: .normal)
    }

    @IBAction func signupAction(_ sender: Any) {
        let vc = SignUpVC(nibName: "SignUpVC", bundle: nil)
        navigationController?.pushViewController(vc, animated: true)
    }
    @IBAction func forgotBtnClick(_ sender: UIButton) {
        let vc = ForgotPasswordVC(nibName: "ForgotPasswordVC", bundle: nil)
        navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func loginBtnClick(_ sender: UIButton) {
        // 1) Safely unwrap and trim the values from text fields
                let email = emailTxtBox.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
                let password = passwordTxtBox.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
                
                // 2) Validate
                guard !email.isEmpty, !password.isEmpty else {
                    showAlert(title: "Missing info", message: "Please enter both email and password.")
                    return
                }
                
                // Optional: simple email format check
                if !isValidEmail(email) {
                    showAlert(title: "Invalid Email", message: "Please enter a valid email address.")
                    return
                }
                
                // 3) Call your API function with the strings
                loginApiCall(emailEntered: email, passwordEntered: password)
        print(emailTxtBox.text ?? "")
        print(passwordTxtBox.text ?? "")
    }
    // Simple email format check (basic)
        func isValidEmail(_ email: String) -> Bool {
            let pattern = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
            return email.range(of: pattern, options: .regularExpression) != nil
        }
        
        // Small helper to show alerts
        func showAlert(title: String, message: String) {
            let a = UIAlertController(title: title, message: message, preferredStyle: .alert)
            a.addAction(UIAlertAction(title: "OK", style: .default))
            present(a, animated: true)
        }
    //loginApiCall(emailEntered: "kunal@gmail.com", passwordEntered: "kunal@321")
}
