//
//  ResetPassVCExtention.swift
//  Kulyx
//
//  Created by bd01 on 25/02/26.
//

import Foundation

extension ResetPassVC {
    
    func resetPassApiCall(Email:String,newPas:String,confPass:String) {
        let params = [
            "email": Email,
              "newPassword": newPas,
              "confirmPassword": confPass
        ]
        otpVerifyResponse.otpVerifyCall(param: params, {
            (res) in
            switch res {
            case .Success(let res):
                if res.success == true{
                    print("resetPassApiCall success")
                    
                    let  vc = LoginVC(nibName: "LoginVC", bundle: nil)
                    
                    self.navigationController?.pushViewController(vc , animated: true)
                    
                }else{
                    print("resetPassApiCall failed")
                }
            case .CustomError(let error):
                print(error)
            }
            
        })
    }
    
}
