//
//  VerifyVCExtention.swift
//  Kulyx
//
//  Created by bd01 on 24/02/26.
//
import UIKit
import Foundation
extension VerifyVC{
    
    func EmailVerifyOtpAPICall(email:String,verificationCode:String) {
        let params = [ "email":email,
                       "verificationCode":verificationCode
        ]
        EmailVerifyOtpResponse.EmailVerifyOtpCall(param: params, {
            (response) in
            switch response {
            case .Success(let res):
                if res.success == true{
                    print("EmailVerifyOtpAPICall succes")
                    
                    let storyboard = UIStoryboard(name: "Main", bundle: nil)
                    if let detailVC = storyboard.instantiateViewController(withIdentifier: "ECommerceTBC") as? ECommerceTBC {
                        
                        self.navigationController?.pushViewController(detailVC, animated: true)
                    }
                    
                }else{
                    print("EmailVerifyOtpAPICall failed")
                }
            case .CustomError(let error):
                print(error)
            }
        })
    }
    
    func EmailVerifyOtpForForgotAPICall(email:String,verificationCode:String) {
        let params = [ "email":email,
                       "otp":verificationCode
        ]
        ForForgotVerifyOtpResponse.EmailVerifyOtpForForgotCall(param: params, {
            (response) in
            switch response {
            case .Success(let res):
                if res.success == true{
                    print("EmailVerifyOtp forgot APICall succes")
                    let  vc = ResetPassVC(nibName: "ResetPassVC", bundle: nil)
                    vc.emailId = email
                    self.navigationController?.pushViewController(vc , animated: true)
                    
                }else{
                    print("EmailVerifyOtp forgot APICall failed")
                }
            case .CustomError(let error):
                print(error)
            }
        })
    }
    
}
