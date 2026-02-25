 
import Foundation

// MARK: - Welcome
struct SignUpRequest: Codable {
    let success: Bool?
    let data: SignUp?
    let message, timestamp: String?
    
    static func signUpCall(param :[String: Any],_ completion : ((Result<SignUpRequest>)->Void)?) {
   
           APICall.PostAPI(apiType: .POST, endPoint: .signUp, strID: "", jsonString: param, forceDecoding: true, decodableObj: SignUpRequest.self, complection: {
               (res) in
               switch res {
               case .Success(let res, _):
                   DispatchQueue.main.async {
                   completion?(.Success(res!))
//                       print(res ?? "")
   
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
struct SignUp: Codable {
    let user: User?
    let accessToken, refreshToken, tokenExpiresAt, tokenCreatedAt: String?
    let deviceSession: DeviceSession?
}


