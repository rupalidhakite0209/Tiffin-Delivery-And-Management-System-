//
//  SettingsViewController.swift
//  Tiffin Delivery And Managment
//
//  Created by jitendra sharma on 09/08/24.
//

import UIKit

class SettingsViewController: UIViewController {

    @IBOutlet weak var labelUername: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()

        let user_name = UserDefaults.standard.value(forKey: "user_name") as! String
        let email = UserDefaults.standard.value(forKey: "email") as! String
        labelUername.text = "\(user_name) \(email)"
    }
    
    @IBAction func onLogout(_ sender: Any) {
        // clear all the cache items
        let userDefaults = UserDefaults.standard
        userDefaults.set("", forKey: "user_name")
        userDefaults.set("", forKey: "email")
        userDefaults.set("", forKey: "phone")
        userDefaults.set("", forKey: "role")
        userDefaults.set("", forKey: "token")
        userDefaults.set(false, forKey: "loginStatus")
        
        userDefaults.synchronize()
        
        // go to the login screen
        let sceneDelegate = UIApplication.shared.connectedScenes.first!.delegate as! SceneDelegate
        
        sceneDelegate.startLoginWorkflow()
    }
}
