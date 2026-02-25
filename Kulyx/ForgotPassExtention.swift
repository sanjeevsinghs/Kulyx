//
//  ForgotPassExtention.swift
//  Kulyx
//
//  Created by bd01 on 23/02/26.
//
import UIKit
import Foundation

extension ForgotPasswordVC {
    
    func forgotPassAPICall(email:String) {
        
        let params = [
                       "email":email
        ]
        ForgotPassResponse.ForgotPassCall(param:params,{
            (responce) in
            switch responce{
            case .Success(let res):
                if res.success == true{
                    print("ForgotPassCall api run success")
                    
                    let vc = VerifyVC(nibName: "VerifyVC", bundle: nil)
                    vc.ForgotEmailID = email
                    vc.forForgotPass = true
                    self.navigationController?.pushViewController(vc, animated: true)
                    
//                    print(responce)
                }else {
                    print("ForgotPassCall api not run success")
                }
            case .CustomError(let error):
                print(error)
            }
        })
    }
    
}
