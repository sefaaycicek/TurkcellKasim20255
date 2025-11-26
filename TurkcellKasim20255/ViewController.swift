//
//  ViewController.swift
//  TurkcellKasim20255
//
//  Created by Sefa Aycicek on 25.11.2025.
//

import UIKit

// Modal, present ettiğimiz
// Navigation, push ettiğimiz
// TabbarController

class ViewController: UIViewController {

    //@IBOutlet weak var textField: UITextField!
    //let keyboardManager = KeyboardManager()
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        //textField.text = "selam"
        
        self.view.backgroundColor = UIColor.yellow
        
        self.view.subviews.forEach { item in
            if item is UITextField {
                item.backgroundColor = UIColor.green
            }
        }
        
        //textField.superview?.backgroundColor = UIColor.red
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let viewController = segue.destination as? CustomNavigation {
            viewController.user = User(email: "saycicek@gmail.com")
        }
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        self.view.endEditing(true)
    }
    
    @IBAction func openNavigation() {
        /*/*let storyboard = UIStoryboard(name: "Products", bundle: nil)
        guard let viewController = storyboard.instantiateViewController(withIdentifier: "CustomNavigation") as? CustomNavigation else {
            return
        }*/
        
        let viewController = TurkcellStorydboard.products.viewController(viewControllerClass: CustomNavigation.self)
        
        viewController.modalTransitionStyle = .crossDissolve
        viewController.modalPresentationStyle = .fullScreen
        viewController.user = User(email: "saycicek@gmail.com")
        self.present(viewController, animated: true, completion: nil)*/
        
        
        let storyboard = UIStoryboard(name: "Products", bundle: nil)
        let viewController = storyboard.instantiateViewController(withIdentifier: "tabbar")
        viewController.modalTransitionStyle = .crossDissolve
        viewController.modalPresentationStyle = .fullScreen
        self.present(viewController, animated: true, completion: nil)
    }
}

extension ViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.endEditing(true)
        return true
    }
}

extension ViewController : UITextViewDelegate {
}

/*class KeyboardManager : NSObject, UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.endEditing(true)
        return true
    }
}

class PhoneNumberFormatterDelegate : NSObject, UITextFieldDelegate {
    
}*/


enum TurkcellStorydboard : String {
    case main = "Main"
    case products = "Products"
    
    var instance : UIStoryboard {
        return UIStoryboard(name: self.rawValue, bundle: nil)
    }
    
    func viewController<T : UIViewController>(viewControllerClass : T.Type) -> T {
        let storyBoardId  = (viewControllerClass as UIViewController.Type).storyboardID
        guard let viewController = self.instance.instantiateViewController(withIdentifier: storyBoardId) as? T else  {
            fatalError("ViewController not found : \(storyBoardId)")
        }
        return viewController
    }
}

extension UIViewController {
    class var storyboardID : String {
        return "\(self)"
    }
}
