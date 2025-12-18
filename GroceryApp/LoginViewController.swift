//
//  ViewController.swift
//  GroceryApp
//
//  Created by Mac on 16/12/25.
//

import UIKit

class LoginViewController: UIViewController {

    @IBOutlet weak var emailTextFeild: UITextField!
    
    
    @IBOutlet weak var passwordTextFeild: UITextField!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    
    @IBAction func regiBtn(_ sender: UIButton) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "RegisterViewController") as! RegisterViewController
        
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func btnLogin(_ sender: Any) {
        
         loginCheckData()
        
    }
 
//MARK : login function
    
  func loginCheckData(){
        
        guard let email = emailTextFeild.text, !email.isEmpty,
              let password = passwordTextFeild.text, !password.isEmpty else {
            
            showAlert(title: "Error", message: "email or password is missing")
            
            return
        }
        
        guard checkValidEmail(email: email) else {
            
            showAlert(title: "Error", message: "Please enter valid email")
            return
        }
        
        guard password.count >= 6 else {
            
            showAlert(title: "Error", message: "Please enter password greater than 6 digits")
            return
        }
        
        let savedemail = UserDefaults.standard.value(forKey: AuthKeys.email)
        let savedPassword = UserDefaults.standard.value(forKey: AuthKeys.password)
        
        if email == savedemail as! String && password == savedPassword as! String {
            UserDefaults.standard.setValue(true, forKey: AuthKeys.isLoggedin)
            
            let vc = self.storyboard?.instantiateViewController(withIdentifier: "ProductTabViewController") as! ProductTabViewController
            
            self.navigationController?.pushViewController(vc, animated: true)
            
        }else{
            
            showAlert(title: "Error", message: "Invalid email or password")
        }
        
        
    }
    
//MARK : Alert Handler
    
    func showAlert(title : String, message : String){
        
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Ok", style: .cancel))
        
        present(alert, animated: true)
    }
    
 
//MARK : Email validation
    
    func checkValidEmail(email : String) ->Bool {
        
        let emailPattern = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        let emailPredicate = NSPredicate(format: "SElF MATCHES %@", emailPattern)
        
       return emailPredicate.evaluate(with: email)
        
    }
    


}

