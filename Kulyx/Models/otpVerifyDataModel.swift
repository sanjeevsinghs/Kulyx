//
//  otpVerifyDataModel.swift
//  Kulyx
//
//  Created by bd01 on 23/02/26.
//

import Foundation

// MARK: - Welcome
struct otpVerifyResponse: Codable {
   let success: Bool?
   let data: String?
   let message, timestamp: String?
   
   static func otpVerifyCall(param :[String: Any],_ completion : ((Result<otpVerifyResponse>)->Void)?) {
       
          APICall.PostAPI(apiType: .POST, endPoint: .otpVerifyforgotpass, strID: "", jsonString: param, forceDecoding: true, decodableObj: otpVerifyResponse.self, complection: {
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
