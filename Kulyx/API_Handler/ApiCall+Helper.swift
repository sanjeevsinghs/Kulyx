

import Foundation
import UIKit
import Alamofire
extension APICall {
    static let timeOutInterval = 300.0

    //MARK:- API Call With Alamofire
    
    class func PostAPI <T: Decodable> (apiType: HttpRequestType = .POST,
                                       endPoint: SubUrl,
                                       strID: String = "",
                                       jsonString: [String: Any],
                                       forceDecoding: Bool = true,
                                       decodableObj: T.Type,
                                       complection: @escaping((ResultAPI<T?>)->())) {
        guard isNetworkAvailable else {
            complection(.CustomError(strNoNetwork_Err))
            return
        }
        
        // Get Final URL
        var finalURL = APICall.MainBaseURL + endPoint.rawValue
        
        if !strID.isEmpty {
            finalURL = APICall.MainBaseURL + endPoint.rawValue + strID //+ "/"
        }
        
        let manager = AF
//        let manager = Alamofire.SessionManager.default
        manager.session.configuration.timeoutIntervalForRequest = timeOutInterval
        let method = apiType.rawValue
        var tokenHeader :[String: String] = [:]
        if let Token = UserTempData.returnValue(.UserAccessToken) {
            tokenHeader = ["Accept" : "application/json",
                           "Authorization": "Bearer " + "\(Token)"
                          ]
        }
        
        let header = HTTPHeaders(tokenHeader)

        
        manager.request(finalURL, method: HTTPMethod(rawValue: method), parameters: jsonString,encoding: JSONEncoding.default, headers: header).responseData { response in
//        responseDecodable(of: T.self) { response in
//            let statusCode = response.response?.statusCode
//            if statusCode == 400 || statusCode == 401{
//                
//                print("Your session has been expired please login again.Your session has been expired please login again.")
//            }
                //                if let lastVc = UIApplication{
                ////                if let lastVc = UIApplication.topViewController(){
                //                    let alertVC = UIAlertController(title: "", message: "Your session has been expired please login again.", preferredStyle: .alert)
                //                    let alertAction = UIAlertAction(title: "OK", style: .default, handler: {(action) in
                //                        let vc = LoginVC(nibName: "LoginVC", bundle: nil)
                //                        let userHelperData = [UserTempData.userDataKeys.mpin,UserTempData.userDataKeys.phoneNumber,UserTempData.userDataKeys.isEnterFromLogin,UserTempData.userDataKeys.UserAccessToken,UserTempData.userDataKeys.userUniqueId,UserTempData.userDataKeys.pinCode]
                //                        UserTempData.clearDataForKey(arr: userHelperData)
                //                        lastVc.navigationController?.pushViewController(vc, animated: false)
                //                    })
                //                    alertVC.addAction(alertAction)
                //                    DispatchQueue.main.async {
                //                        lastVc.present(alertVC, animated: true, completion: nil)
                //                    }
                //                }
                //            }else{
//                                switch response.result {
//                                case .success:
//                                    do {
//                
//                                        let jsonData = try? JSONSerialization.data(withJSONObject: response.result)
//                                        print(String(data: jsonData!, encoding: .utf8)!)
//                
//                                        let response = try JSONDecoder().decode(decodableObj.self, from: jsonData!)
//                                        print(response)
//                
//                                        complection(.Success(response, jsonData ?? Data()))
//                                        //                                let respons = try JSONDecoder().decode(decodableObj.self, from: res)
//                                    }
//                                    catch let decodingError {
//                                        complection(.CustomError(decodingError.localizedDescription))
//                
//                                    }
//                                case .failure(let error):
//                                    complection(.CustomError(error.localizedDescription))
//                                }
            
            switch response.result {
                    case .success(let data):
                do{
                    let jsonResponce = try JSONDecoder().decode(T.self, from: data)
//                    print(jsonResponce)
                    complection(.Success(jsonResponce, data))
                }catch{
                    complection(.CustomError(error.localizedDescription))
                }
                    case .failure(let error):
                        complection(.CustomError(error.localizedDescription))
                    }
            
        }

    
}
   
    class func GetAPI <T: Decodable> (apiType: HttpRequestType = .GET,
                                       endPoint: SubUrl,
                                       strID: String = "",
                                       forceDecoding: Bool = true,
                                       decodableObj: T.Type,
                                       complection: @escaping((ResultAPI<T?>)->())) {
        guard isNetworkAvailable else {
            complection(.CustomError(strNoNetwork_Err))
            return
        }
        
        // Get Final URL
        var finalURL = APICall.MainBaseURL + endPoint.rawValue
        
        if !strID.isEmpty {
            finalURL = APICall.MainBaseURL + endPoint.rawValue + strID //+ "/"
        }
        
        let manager = AF
//        let manager = Alamofire.SessionManager.default
        manager.session.configuration.timeoutIntervalForRequest = timeOutInterval
        let method = apiType.rawValue
        var tokenHeader :[String: String] = [:]
        if let Token = UserTempData.returnValue(.UserAccessToken) {
            tokenHeader = ["Accept" : "application/json",
                           "Authorization": "Bearer " + "\(Token)"
                          ]
        }
        
        let header = HTTPHeaders(tokenHeader)

        
        manager.request(finalURL, method: HTTPMethod(rawValue: method),encoding: JSONEncoding.default, headers: header).responseData { response in
//        responseDecodable(of: T.self) { response in
//            let statusCode = response.response?.statusCode
//            if statusCode == 400 || statusCode == 401{
//
//                print("Your session has been expired please login again.Your session has been expired please login again.")
//            }
                //                if let lastVc = UIApplication{
                ////                if let lastVc = UIApplication.topViewController(){
                //                    let alertVC = UIAlertController(title: "", message: "Your session has been expired please login again.", preferredStyle: .alert)
                //                    let alertAction = UIAlertAction(title: "OK", style: .default, handler: {(action) in
                //                        let vc = LoginVC(nibName: "LoginVC", bundle: nil)
                //                        let userHelperData = [UserTempData.userDataKeys.mpin,UserTempData.userDataKeys.phoneNumber,UserTempData.userDataKeys.isEnterFromLogin,UserTempData.userDataKeys.UserAccessToken,UserTempData.userDataKeys.userUniqueId,UserTempData.userDataKeys.pinCode]
                //                        UserTempData.clearDataForKey(arr: userHelperData)
                //                        lastVc.navigationController?.pushViewController(vc, animated: false)
                //                    })
                //                    alertVC.addAction(alertAction)
                //                    DispatchQueue.main.async {
                //                        lastVc.present(alertVC, animated: true, completion: nil)
                //                    }
                //                }
                //            }else{
//                                switch response.result {
//                                case .success:
//                                    do {
//
//                                        let jsonData = try? JSONSerialization.data(withJSONObject: response.result)
//                                        print(String(data: jsonData!, encoding: .utf8)!)
//
//                                        let response = try JSONDecoder().decode(decodableObj.self, from: jsonData!)
//                                        print(response)
//
//                                        complection(.Success(response, jsonData ?? Data()))
//                                        //                                let respons = try JSONDecoder().decode(decodableObj.self, from: res)
//                                    }
//                                    catch let decodingError {
//                                        complection(.CustomError(decodingError.localizedDescription))
//
//                                    }
//                                case .failure(let error):
//                                    complection(.CustomError(error.localizedDescription))
//                                }
            
            switch response.result {
                    case .success(let data):
                do{
                    let jsonResponce = try JSONDecoder().decode(T.self, from: data)
//                    print(jsonResponce)
                    complection(.Success(jsonResponce, data))
                }catch{
                    complection(.CustomError(error.localizedDescription))
                }
                    case .failure(let error):
                        complection(.CustomError(error.localizedDescription))
                    }
            
        }

    
}
    
    
    
    class func PUTApi <T: Decodable> (apiType: HttpRequestType = .GET,
                                       endPoint: SubUrl,
                                       strID: String = "",
                                       jsonString: [String: AnyObject],
                                       forceDecoding: Bool = true,
                                       decodableObj: T.Type,
                                       token:String?,
                                       complection: @escaping((ResultAPI<T?>)->())) {
        guard isNetworkAvailable else {
            complection(.CustomError(strNoNetwork_Err))
            return
        }
        
        // Get Final URL
        var finalURL = APICall.MainBaseURL + endPoint.rawValue
        
        if !strID.isEmpty {
            finalURL = APICall.MainBaseURL + endPoint.rawValue + strID + "/"
        }
        
//        let manager = Alamofire.SessionManager.default
        let manager = AF
        manager.session.configuration.timeoutIntervalForRequest = timeOutInterval
        let method = apiType.rawValue
        var tokenHeader :[String: String] = [:]
        if let Token = token {
            tokenHeader = ["token": Token]
        }
        let header = HTTPHeaders(tokenHeader)
        
        manager.request(finalURL, method: HTTPMethod(rawValue: method), parameters: jsonString,encoding: JSONEncoding.default,headers: header).responseDecodable(of: T.self) { response in
            switch response.result {
            case .success:
                do {
                    let jsonData = try? JSONSerialization.data(withJSONObject:response.result)
                    let response = try JSONDecoder().decode(decodableObj.self, from: jsonData!)
                    complection(.Success(response, jsonData ?? Data()))
                    //                                let respons = try JSONDecoder().decode(decodableObj.self, from: res)
                }
                catch let decodingError {
                    complection(.CustomError(decodingError.localizedDescription))
                    
                }
            case .failure(let error):
                complection(.CustomError(error.localizedDescription))
            }
         
    }

    
}
    
    
    
    
    
    
//    class func deleteAPI<T: Decodable>(apiType: HttpRequestType = .GET,
//                                       endPoint: SubUrl,
//                                       strID: String = "",
//                                       jsonString: [String: String],
//                                       forceDecoding: Bool = true,
//                                       decodableObj: T.Type,
//                                       token:String?,
//                                       complection: @escaping((ResultAPI<T?>)->())) {
//        guard isNetworkAvailable else {
//            complection(.CustomError(strNoNetwork_Err))
//            return
//        }
//        
//        // Get Final URL
//        var finalURL = APICall.MainBaseURL + endPoint.rawValue
//        
//        if !strID.isEmpty {
//            finalURL = APICall.MainBaseURL + endPoint.rawValue + strID + "/"
//        }
//        
//        let manager = AF
////        let manager = Alamofire.SessionManager.default
//        manager.session.configuration.timeoutIntervalForRequest = timeOutInterval
//        var tokenHeader :[String: String] = [:]
//        if let Token = token {
//            tokenHeader = ["token": Token, "accept": "application/json", "Content-Type": "application/x-www-form-urlencoded"]
//        }
//        let header = HTTPHeaders(tokenHeader)
//      //  let headers = ["token": token, "accept": "application/json"]
//        manager.request(finalURL, method: .delete, parameters: jsonString, headers: header).responseJSON { response in
//        
//        
//
////            manager.request(finalURL, method: .delete, parameters: jsonString,headers: header).responseJSON { response in
//            switch response.result {
//            case .success:
//                do {
//                    let jsonData = try? JSONSerialization.data(withJSONObject:response.result)
//                    let response = try JSONDecoder().decode(decodableObj.self, from: jsonData!)
//                    complection(.Success(response, jsonData ?? Data()))
//                    //                                let respons = try JSONDecoder().decode(decodableObj.self, from: res)
//                }
//                catch let decodingError {
//                    complection(.CustomError(decodingError.localizedDescription))
//                    
//                }
//            case .failure(let error):
//                complection(.CustomError(error.localizedDescription))
//            }
//         
//    }
//    }
    
      
    
    
    
    
    class func deleteAPI<T: Decodable>(
        apiType: HttpRequestType = .DELETE,
        endPoint: SubUrl,
        strID: String = "",
        jsonString: [String: String]? = nil,
        forceDecoding: Bool = true,
        decodableObj: T.Type,
        token:String?,
        complection: @escaping((ResultAPI<T?>)->())
    ) {
        
        guard isNetworkAvailable else {
            complection(.CustomError(strNoNetwork_Err))
            return
        }
        
        var finalURL = APICall.MainBaseURL + endPoint.rawValue
        
        if !strID.isEmpty {
            finalURL += strID
        }
        
        var tokenHeader :[String: String] = [:]
        if let Token = UserTempData.returnValue(.UserAccessToken) {
            tokenHeader = ["Accept" : "application/json",
                           "Authorization": "Bearer " + "\(Token)"
                          ]
        }
        
        let header = HTTPHeaders(tokenHeader)
        
        let manager = AF
        
        manager.request(
            finalURL,
            method: .delete,
            parameters: jsonString,
            encoding: JSONEncoding.default,
            headers: header
        )
        .validate()
        .responseDecodable(of: decodableObj.self) { response in
            
            switch response.result {
                
            case .success(let decodedObject):
                
                complection(.Success(decodedObject, response.data ?? Data()))
                
            case .failure(let error):
                
                complection(.CustomError(error.localizedDescription))
            }
        }
    }

    
//    
//    class func PostAPIWithImage <T: Decodable> (apiType: HttpRequestType = .POST,
//                                                endPoint: SubUrl,
//                                                isDoc: Bool = false,
//                                                strID: String = "",
//                                                jsonString: [String: AnyObject],
//                                                forceDecoding: Bool = true,
//                                                decodableObj: T.Type,
//                                                imageData: [String: Data],
//                                                complection: @escaping((ResultAPI<T?>)->())) {
//            
//            
//            guard isNetworkAvailable else {
//                complection(.CustomError(strNoNetwork_Err))
//                return
//            }
//            
//            // Get Final URL
//            var finalURL = APICall.MainBaseURL + endPoint.rawValue
//            
//            if !strID.isEmpty {
//                finalURL = APICall.MainBaseURL + endPoint.rawValue + strID + "/"
//            }
//        
//        
//        
//        
//        var tokenHeader :[String: String] = [:]
//        if let strToken = UserTempData.returnValue(.UserAccessToken) {
//            tokenHeader = ["Authorization": "Bearer " + "\(strToken)"]
//        }
//        
//        
//        let header = HTTPHeaders(tokenHeader)
//
//
//            let manager = AF
////            let manager = Alamofire.SessionManager.default
//            manager.session.configuration.timeoutIntervalForRequest = timeOutInterval
//        
//        
//            manager.upload(multipartFormData: { (formdata) in
//                for (key, value) in jsonString {
//                    
//                    if value is String {
//                        formdata.append((value as AnyObject).data(using: String.Encoding.utf8.rawValue)!, withName: key)
//                    }
//                }
//                for (key, value) in imageData {
//                    if isDoc{
//                        let keyAndPath = key.components(separatedBy: "/")
//                        formdata.append(value, withName: keyAndPath[0], fileName: "\(keyAndPath[1])".replacingOccurrences(of: " ", with: "_"), mimeType:"application/pdf")
//                    }else{
//                        let keyAndPath = key.components(separatedBy: "/")
//                        formdata.append(value, withName: keyAndPath[0], fileName: "\(keyAndPath[1])".replacingOccurrences(of: " ", with: "_"), mimeType: "image/jpeg")
//                    }
//                   
//                }
//            }, to: finalURL, method: HTTPMethod(rawValue: apiType.rawValue), headers: header, requestModifier: { (encodingResult) in
////            }, to: finalURL, method: HTTPMethod(rawValue: apiType.rawValue), headers: header, encodingCompletion: { (encodingResult) in
//                
//                switch encodingResult {
//                case .success(let upload,_,_):
//                    
//                    upload.responseJSON(completionHandler: { (response) in
//                        
//                        switch response.result {
//                        case .success:
//                            
//                            
//                            print("success")
//                            do {
//                                let jsonData = try? JSONSerialization.data(withJSONObject:response.result.value)
//                               
//                                let response = try JSONDecoder().decode(decodableObj.self, from: jsonData!)
//                                print(response)
//                                complection(.Success(response, jsonData ?? Data()))
//                                // let respons = try JSONDecoder().decode(decodableObj.self, from: res)
//                            }
//                            catch let decodingError {
//                                complection(.CustomError(decodingError.localizedDescription))
//                                
//                            }
//                        case .failure(let error):
//                            complection(.CustomError(error.localizedDescription))
//                            print(error)
//                        }
//                    })
//                case .failure(let error):
//                    complection(.CustomError(error.localizedDescription))
//                    print(error)
//                }
//            })
//        }

}
