//
//  DeletWishList.swift
//  Kulyx
//
//  Created by bd01 on 19/02/26.
//

import Foundation

// MARK: - Welcome
struct DeletWishListRequest: Codable {
    let success: Bool
    let message: String
    let data: String?
    
    
    static func DeletWishListCall(userId:String,productId:String,_ completion : ((Result<DeletWishListRequest>)->Void)?) {
       
        APICall.deleteAPI(apiType: .DELETE, endPoint: .deletFromWishList, strID: "/\(userId)/\(productId)", jsonString: [:], forceDecoding: true, decodableObj: DeletWishListRequest.self, token: "\(UserTempData.returnValue(.UserAccessToken) ?? "")",complection: {
            (res) in
            switch res {
            case .Success(let res, _):
                DispatchQueue.main.async {
                completion?(.Success(res!))
                    
                }
            case .CustomError(let str):
                DispatchQueue.main.async {
                completion?(.CustomError(str))
                }
            }
        })
    }
    
    
}
