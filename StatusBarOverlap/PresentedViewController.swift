//
//  PresentedViewController.swift
//  StatusBarOverlap
//
//  Created by 0x67 on 2025-09-02.
//


import UIKit

class PresentedViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.view.backgroundColor = .red
        // Do any additional setup after loading the view.
        self.navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Close", style: .plain, target: self, action: #selector(close))
    }
    
    @objc func close() {
        self.dismiss(animated: true)
    }
    
    override var prefersStatusBarHidden: Bool {
        return true
    }
}
