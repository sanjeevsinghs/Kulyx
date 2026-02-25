//
//  SignUpEmailVerify.swift
//  Kulyx
//
//  Created by bd01 on 23/02/26.
//


import Foundation

// MARK: - Welcome
struct SignUpEmailVerifyResponse: Codable {
   let success: Bool
   let data: SignUpEmailVerify
   let message, timestamp: String
    
    
   static func signUpEmailVerifyCall(param : [String: Any],_ completion : ((Result<SignUpEmailVerifyResponse>)->Void)?) {
  
       APICall.PostAPI(apiType: .POST, endPoint: .emailVerify, strID: "", jsonString: param, forceDecoding: true, decodableObj: SignUpEmailVerifyResponse.self, complection: {
              (res) in
              switch res {
              case .Success(let res, _):
                  DispatchQueue.main.async {
                  completion?(.Success(res!))
//                      print(res ?? "")
  
                  }
              case .CustomError(let str):
                  DispatchQueue.main.async {
                  completion?(.CustomError(str))
                  }
              }
          })
      }
   
}

struct SignUpEmailVerify: Codable {
    let email :String
}
