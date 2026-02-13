
import Foundation

final class UserTempData {

    enum userDataKeys : String {
//        case firstName  = "first_name"
//        case lastName = "last_name"
        case mpin
        case phoneNumber
        case isEnterFromLogin
        case UserAccessToken
        case userUniqueId
        case pinCode
        case coachId 
        case sessionId 
        // data for user profile
   //     case userImg
        case unreadCount
        case newUserPhoneNumer
        case newUserEmailId
        case newUserUniqueId
        case mainCoachExists
        case isAuthrizedHealthKit
        case eventBannerLastShownDate
        case eventBannerShownType
        case eventBannerShownId

    }

 //   let token = UserData.returnValue(.token) as? String ?? ""
    
    // MARK:- init Methods
    private init() {}
    private static let userdefault = UserDefaults.standard
    
    // MARK:- Save Data
    class func saveData(_ type: userDataKeys, _ value: Any) {
        userdefault.set(value, forKey: type.rawValue)
    }
    

    
    // MARK:- Get Data
    class func returnValue(_ type: userDataKeys)->Any? {
        return userdefault.value(forKey: type.rawValue)
    }
    
    // MARK:- Synchronize
    class func synchronize() {
        userdefault.synchronize()
    }
    
    // MARK: - Clear Data
//    class func clearData() {
//        let domain = Bundle.main.bundleIdentifier!
//        userdefault.removePersistentDomain(forName: domain)
//        userdefault.synchronize()
//    }
    
    class func clearDataForKey(arr: [userDataKeys]) {
        for key in arr {
            userdefault.removeObject(forKey: key.rawValue)
        }
    }
    
} //class

final class UserPersonalDetail {
//    class func saveDetails(detail: OtpData) {
//        if let data = try? JSONEncoder().encode(detail) {
//            UserDefaults.standard.set(data, forKey: "UserPersonalDetail")
//        }
//    }
//    
//    class func fetchUserDetail() -> OtpData {
//        let data = UserDefaults.standard.value(forKey: "UserPersonalDetail") as? Data
//        let details = (try? JSONDecoder().decode(OtpData.self, from: data ?? Data()))
//
//        return details!
//    }
//    
    class func clearData() {
        let isAuthrizedHealthKit = UserTempData.returnValue(.isAuthrizedHealthKit)
        
        let domain = Bundle.main.bundleIdentifier!
        UserDefaults.standard.removePersistentDomain(forName: domain)
        UserDefaults.standard.synchronize()
        
        if isAuthrizedHealthKit != nil{
            UserTempData.saveData(.isAuthrizedHealthKit, isAuthrizedHealthKit!)
        }
    }
}

