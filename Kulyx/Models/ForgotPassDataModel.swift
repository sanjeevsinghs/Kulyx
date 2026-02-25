//
//  ForgotPassDataModel.swift
//  Kulyx
//
//  Created by bd01 on 23/02/26.
//

import Foundation

// MARK: - Welcome
struct ForgotPassResponse: Codable {
   let success: Bool?
   let message: String?
   
   static func ForgotPassCall(param :[String: Any],_ completion : ((Result<ForgotPassResponse>)->Void)?) {
  
          APICall.PostAPI(apiType: .POST, endPoint: .forgotPass, strID: "", jsonString: param, forceDecoding: true, decodableObj: ForgotPassResponse.self, complection: {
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


