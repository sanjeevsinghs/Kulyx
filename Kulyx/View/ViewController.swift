//
//  ViewController.swift
//  Kulyx
//
//  Created by bd01 on 14/01/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet var logInLbl: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()

        let vc = storyboard?.instantiateViewController(identifier: "ECommerceTBC") as! ECommerceTBC
        navigationController?.pushViewController(vc, animated: true)
        
//        let vc = LoginVC(nibName: "LoginVC", bundle: nil)
//        navigationController?.pushViewController(vc, animated: true)
//        let vc = ECommerceMainPage(nibName: "ECommerceMainPage", bundle: nil)
//        navigationController?.pushViewController(vc, animated: true)
        
        
//        func printSystemFonts() {
//            // Use this identifier to filter out the system fonts in the logs.
//            let identifier: String = "[SYSTEM FONTS]"
//            // Here's the functionality that prints all the system fonts.
//            for family in UIFont.familyNames as [String] {
//                debugPrint("\(identifier) FONT FAMILY :  \(family)")
//                for name in UIFont.fontNames(forFamilyName: family) {
//                    debugPrint("\(identifier) FONT NAME :  \(name)")
//                }
//            }
//        }
//        printSystemFonts()
        
    }


}
