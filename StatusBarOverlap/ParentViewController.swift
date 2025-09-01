//
//  ParentViewController.swift
//  StatusBarOverlap
//
//  Created by 0x67 on 2025-09-02.
//


import UIKit

class ParentViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.navigationItem.leftBarButtonItem = UIBarButtonItem(title: "Left", style: .plain, target: nil, action: nil)
        self.navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Right", style: .plain, target: nil, action: nil)
        
        self.navigationController?.navigationBar.backgroundColor = .orange
        
        let ubtton = UIButton()
        ubtton.frame = self.view.bounds
        ubtton.setTitle("PRESENT", for: .normal)
        ubtton.setTitleColor(.gray, for: .normal)
        ubtton.addTarget(self, action: #selector(showTestController), for: .touchUpInside)
        self.view.addSubview(ubtton)
    }
    
    @objc
    func showTestController() {
        let viewController = PresentedViewController()
        viewController.modalPresentationStyle = .fullScreen

        let navigationController = UINavigationController(rootViewController: viewController)
        navigationController.modalPresentationStyle = .fullScreen
        
        self.present(navigationController, animated: true)
    }
}