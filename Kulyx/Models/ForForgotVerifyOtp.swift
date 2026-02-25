//
//  ForForgotVerifyOtp.swift
//  Kulyx
//
//  Created by bd01 on 25/02/26.
//

import Foundation

struct ForForgotVerifyOtpResponse: Codable {
    let success: Bool?
    let message: String?
    
    
    
//    struct func EmailVerifyOtpCall(param : [String: Any]) {
//
//    }
    static func EmailVerifyOtpForForgotCall(param :[String: Any],_ completion : ((Result<ForForgotVerifyOtpResponse>)->Void)?) {
        

        APICall.PostAPI(apiType: .POST, endPoint: .authvVerifyOtpForForgot, strID: "", jsonString: param, forceDecoding: true, decodableObj: ForForgotVerifyOtpResponse.self, complection: {
            (res) in
            switch res{
            case .Success(let res, _):
                DispatchQueue.main.async {
                    completion?(.Success(res!))
                }
            case .CustomError(let error):
                DispatchQueue.main.async {
                    completion?(.CustomError(error))
                }
            }
        })
    }
}

