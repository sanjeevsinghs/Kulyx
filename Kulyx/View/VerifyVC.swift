//
//  VerifyVC.swift
//  Kulyx
//
//  Created by bd01 on 20/02/26.
//

import UIKit

class VerifyVC: UIViewController {
    
    @IBOutlet var resendOtp: UIButton!
    @IBOutlet var otpFields: [UITextField]!
    var apiData:SignUpEmailVerify?
    
    var forSignUp:Bool = false
    var forForgotPass:Bool = false
    var ForgotEmailID:String = ""
    
    
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        for field in otpFields {
            field.delegate = self
            field.keyboardType = .numberPad

        }
    }

    
    func getOTP() -> String {
        return otpFields.compactMap { $0.text }.joined()
    }
    
    @IBAction func otpVerify(_ sender: UIButton) {
        
        let otp = getOTP()
            if otp.count == otpFields.count {
                print("OTP is: \(otp)")
                
            } else {
                print("Please enter complete OTP")
            }
        EmailVerifyOtpAPICall(email: apiData?.email ?? "", verificationCode: otp)

        if forForgotPass == true{
            EmailVerifyOtpForForgotAPICall(email: ForgotEmailID, verificationCode: otp)
            print(ForgotEmailID)
            print(otp)
            
        }
        
    }
    
}

extension VerifyVC: UITextFieldDelegate {
    
    func textField(_ textField: UITextField,
                   shouldChangeCharactersIn range: NSRange,
                   replacementString string: String) -> Bool {
        
        guard let index = otpFields.firstIndex(of: textField) else { return true }
        
        // If deleting (Backspace)
        if string.isEmpty {
            textField.text = ""
            
            if index > 0 {
                otpFields[index - 1].becomeFirstResponder()
            }
            
            return false
        }
        
        // Allow only 1 character
        textField.text = string
        
        // Move forward
        if index < otpFields.count - 1 {
            otpFields[index + 1].becomeFirstResponder()
        } else {
            textField.resignFirstResponder()
        }
        
        return false
    }
}
