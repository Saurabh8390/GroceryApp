//
//  RegistrationViewController.swift
//  GroceryApp
//
//  Created by Mac on 18/12/25.
//

import UIKit

class RegisterViewController: UIViewController {

    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Register"
    }

    @IBAction func registerBtnTapped(_ sender: UIButton) {

        let email = emailTextField.text?.trimmingCharacters(in: .whitespaces) ?? ""
        let password = passwordTextField.text ?? ""

        
        if email.isEmpty || password.isEmpty {
            showAlert(message: "All fields are required")
            return
        }

        // Save to UserDefaults
        UserDefaults.standard.set(email, forKey: AuthKeys.email)
        UserDefaults.standard.set(password, forKey: AuthKeys.password)
        UserDefaults.standard.set(true, forKey: AuthKeys.isLoggedin)

        
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "LoginViewController") as! LoginViewController
        
        self.navigationController?.pushViewController(vc, animated: true)
    }

//MARK : Alert Handler
    
    private func showAlert(message: String) {
        
        let alert = UIAlertController(title: "Error",message: message,preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    
}
