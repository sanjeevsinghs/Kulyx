//
//  LoginVCExtension.swift
//  Kulyx
//
//  Created by bd01 on 27/01/26.


import Foundation
import UIKit

extension SignUpVC{
    
    func signUpApiCall(email:String,username:String,password:String,firstName:String,lastName:String,phone:String,profileImage:String) {
        
        let params = [
                       "email":email,
                         "username":username,
                         "password":password,
                         "firstName":firstName,
                         "lastName":lastName,
                         "phone":phone ,
                         "profileImage":profileImage
        ]
        SignUpRequest.signUpCall(param:params,{
            (responce) in
            switch responce{
            case .Success(let res):
                if res.success == true{
                    print("signuup api run success")
                    print(responce)
//                                if let token = res.data.accessToken {
//                                    UserTempData.saveData(.UserAccessToken, token)
//                                    print("Access token saved: \(token)")
//                                }
//                    // ✅ Save User ID
//                            if let userId = res.data.user.id {
//                                UserTempData.saveData(.userUniqueId, userId)
//                                print("User ID saved:", userId)
//                            }

                    
//                    let storyboard = UIStoryboard(name: "Main", bundle: nil)
//                        let tabBarVC = storyboard.instantiateViewController(
//                            withIdentifier: "ECommerceTBC"
//                        ) as! ECommerceTBC
//
//                        let sceneDelegate = UIApplication.shared.connectedScenes
//                            .first?.delegate as? SceneDelegate
//
//                        sceneDelegate?.window?.rootViewController = tabBarVC
//                        sceneDelegate?.window?.makeKeyAndVisible()
//                    let vc = self.storyboard?.instantiateViewController(withIdentifier: "ECommerceTBC") as! ECommerceTBC
//                    self.navigationController?.pushViewController(vc, animated: true)
                }else {
                    print("signup api not run success")
                }
            case .CustomError(let error):
                print(error)
            }
        })
    }
    
    
}
