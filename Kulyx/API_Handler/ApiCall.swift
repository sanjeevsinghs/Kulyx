

import Foundation
import SystemConfiguration

public enum ResultAPI<T> {
    case Success(T, Data)
    case CustomError(String)
}

public enum Result<T> {
    case Success(T)
    case CustomError(String)
}

final class APICall {
    
    // MARK:- Helper Enums
    public enum HttpRequestType: String {
        case GET     = "GET"
        case POST    = "POST"
        case PUT     = "PUT"
        case PATCH   = "PATCH"
        case DELETE  = "DELETE"
    }
    
    public enum EncodingType: String {
        case UrlEncoding     = "urlEncoding"
        case JsonEncoding    = "jsonEncoding"
    }
    
    public enum SubUrl: String {
        case login                    = "auth/login"
        case categori                 = "categories"
        case trendingProduct          = "products/trending"
        case addInWishList            = "wishlist/add"
        case deletFromWishList        = "wishlist/remove"
        case signUp                   = "auth/signup"
        case emailVerify              = "auth/send-verification-email"
        case forgotPass               = "auth/forgot-password"
        case otpVerifyforgotpass      = "auth/reset-password"
        case verifyEmailOtp           = "auth/verify-email"
        case authvVerifyOtpForForgot  = "auth/verify-otp"
        
        //"/wishlist/remove/6932a70f5fe19bf71a05da88/698c12184df3be4188dd483b"
    }
    
    struct ErrorMessageModel: Codable {
        let detail: String?
        let message: String?
    }
    
    // MARK:- Private/Internal Variables
    static internal let strNoData_Err           = "Response data is null."
    static internal let strNoNetwork_Err        = "Network not available. Please try again...!"
    static private let reachabilityManager      = NetworkReachabilityManager()
    static internal var header: [String : String]  {
        var headers = [String: String]()
        
        headers["Content-Type"] = "application/x-www-form-urlencoded"
        headers["Accept"] = "application/json"
        //        }
        return headers
    }
    
    static let boundary = "Boundary-\(UUID().uuidString)"//"---------------------------------\(UUID().uuidString)"
    
    //    static internal var headerForMultipart: [String : String]  {
    //        var headers = [String: String]()
    //        //        if let authToken = UserData.returnValue(.token) as? String {
    //        //            let strToken = "Token" //+ " " + authToken
    //        //            headers["Authorization"] = strToken
    //        //            headers["Accept"] = "application/json"
    //        headers["Client-Service"] = "PetHealth3D-mobile-client"
    //        headers["Auth-Key"] = "U25Wc2VVQndaWFJvWldGc2RHZ3paREl3TWpBPQ"
    //        headers["X-API-KEY"] = "PetHealth3D@CE"
    //        headers["Content-Type"] = "multipart/form-data; boundary=\(boundary)"
    //
    //        //        }
    //        return headers
    //    }
    
    
    
    
    
    // MARK:- Public Variables
    // static var isStaging            = true
    static var isNetworkAvailable = true
    static var isWiFiOn = false
    static var isCellularOn = false
    
    static var serverId : String = {
#if PREPOD
        //return "https://api.coach-dev.tghclinic.com"
        return "https://api.coach.tghclinic.com" //. 2 august 2022, prod url
#else
        return "https://api.kuilyx.com"
#endif
    }()
    
    
    static var webViewBaseUrl : String = {
#if PREPOD
        return "https://member.tghclinic.com"
#else
        return "https://member-dev.tghclinic.com"
#endif
    }()
    
    static var MainBaseURL: String  = serverId + "/api/v1/"
    //{
    
    //    //    if isStaging {
    //        // Base URL
    //
    //    #if PREPOD
    //        return "https://coach-stg-api.tghclinic.com/api/auth/"
    //    #else
    //        return "https://api.coach-dev.tghclinic.com/api/auth/"
    //        //return "https://coach-api.tghclinic.com/api/auth/"
    //    #endif
    //
    //
    //
    //    }()
    
    // MARK:- Public Network availibility
    class public func networkAvailibity() {
        
        reachabilityManager?.listener = { (status) in
            switch status {
            case .reachable(.ethernetOrWiFi), .reachable(.wwan):
                isNetworkAvailable = true
                
                debugPrint("🗼⚡️⚡️⚡️Internet Available⚡️⚡️⚡️🗼")
                if status == .reachable(.ethernetOrWiFi) {
                    isWiFiOn = true
                } else if status == .reachable(.wwan) {
                    isCellularOn = true
                } else {
                    isCellularOn = false
                    isWiFiOn = false
                }
            case .unknown, .notReachable:
                isNetworkAvailable = false
                debugPrint("🗼⚡️⚡️⚡️Internet Not Available⚡️⚡️⚡️🗼")
            }
        }
        reachabilityManager?.startListening()
    }
    
    
} //class

