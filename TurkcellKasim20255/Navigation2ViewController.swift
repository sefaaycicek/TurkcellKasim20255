//
//  Navigation2ViewController.swift
//  TurkcellKasim20255
//
//  Created by Sefa Aycicek on 25.11.2025.
//

import UIKit

class Navigation2ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func goBack() {
        // Bir önceki ekrana gider
        self.navigationController?.popViewController(animated: true)
        
    }

    @IBAction func gotoRoot(_ sender: Any) {
        //self.navigationController?.popToRootViewController(animated: true)
        if let viewController =  self.navigationController?.viewControllers.filter({ $0 is NavigationRootViewController }).first {
            self.navigationController?.popToViewController(viewController, animated: true)
        }
    }
    
    @IBAction func logout(_ sender: Any) {
        self.navigationController?.dismiss(animated: true)
    }
    
}
