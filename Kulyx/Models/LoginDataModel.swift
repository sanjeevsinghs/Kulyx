// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let productDataModel = try? JSONDecoder().decode(ProductDataModel.self, from: jsonData)

import Foundation

// MARK: - ProductDataModel
struct LoginRequest: Codable {
    let success: Bool?
    let data: LoginDataModel?
    let message, timestamp: String?
    
    
    static func loginCall(param :[String: Any],_ completion : ((Result<LoginRequest>)->Void)?) {
       
        APICall.PostAPI(apiType: .POST, endPoint: .login, strID: "", jsonString: param, forceDecoding: true, decodableObj: LoginRequest.self, complection: {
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

// MARK: - DataClass
struct LoginDataModel: Codable {
    let user: User?
    let accessToken, refreshToken, tokenExpiresAt, tokenCreatedAt: String?
    let deviceSession: DeviceSession?
}

// MARK: - DeviceSession
struct DeviceSession: Codable {
    let id, userID, deviceType, deviceName: String?
    let deviceID, ipAddress, loginAt, lastActivityAt: String?
    let isActive: Bool?
    let browser, os, userAgent: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case userID = "userId"
        case deviceType, deviceName
        case deviceID = "deviceId"
        case ipAddress, loginAt, lastActivityAt, isActive, browser, os, userAgent
    }
}

// MARK: - User
struct User: Codable {
    let id, email, username, firstName: String?
    let lastName: String?
    let roles: [String]?
    let userType: String?
    let profileImage, coverImage, bio: String?
    let phone: String?
    let isEmailVerified, isMobileVerified, isOtpVerified, isPersonalised: Bool?
    let activeUser, activeChef, activeSeller, activeRestaurant: Bool?
    let isDeleted: Bool?
    let interests: [String]?
    let restaurantID: String?
    let chefID, lastLoginAt, createdAt, updatedAt: String?
    let deletedAt, deletedBy, createdBy, updatedBy: String?

    enum CodingKeys: String, CodingKey {
        case id, email, username, firstName, lastName, roles, userType, profileImage, coverImage, bio, phone, isEmailVerified, isMobileVerified, isOtpVerified, isPersonalised, activeUser, activeChef, activeSeller, activeRestaurant, isDeleted, interests
        case restaurantID = "restaurantId"
        case chefID = "chefId"
        case lastLoginAt, createdAt, updatedAt, deletedAt, deletedBy, createdBy, updatedBy
    }
}

// MARK: - Encode/decode helpers

class JSONCodingKey: CodingKey {
    let key: String

    required init?(intValue: Int) {
            return nil
    }

    required init?(stringValue: String) {
            key = stringValue
    }

    var intValue: Int? {
            return nil
    }

    var stringValue: String {
            return key
    }
}

