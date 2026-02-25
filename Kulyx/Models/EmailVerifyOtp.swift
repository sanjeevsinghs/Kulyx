//
//  EmailVerifyOtp.swift
//  Kulyx
//
//  Created by bd01 on 24/02/26.
//

import Foundation

struct EmailVerifyOtpResponse: Codable {
    let success: Bool
    let data: EmailVerifyOtp?
    let message, timestamp: String
    
    
    
//    struct func EmailVerifyOtpCall(param : [String: Any]) {
//        
//    }
    static func EmailVerifyOtpCall(param :[String: Any],_ completion : ((Result<EmailVerifyOtpResponse>)->Void)?) {
        

        APICall.PostAPI(apiType: .POST, endPoint: .verifyEmailOtp, strID: "", jsonString: param, forceDecoding: true, decodableObj: EmailVerifyOtpResponse.self, complection: {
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
struct EmailVerifyOtp: Codable {
    let email: String?
    let isEmailVerified: Bool?
}
