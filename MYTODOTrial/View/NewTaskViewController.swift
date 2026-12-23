//
//  NewTaskViewController.swift
//  MYTODOTrial
//
//  Created by TaqieAllah on 22/12/2026.
//

import UIKit

class NewTaskViewController: UIViewController,UITextFieldDelegate {
    var task: ((String) -> Void)?
               
    @IBOutlet weak var field: UITextField!
    override func viewDidLoad() {
        super.viewDidLoad()
        field.delegate = self
        
        title = "Adding new Task"
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Save", style: .prominent, target: self, action: #selector(saveBtn))

    }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        return true
    }

    @objc func saveBtn(){
        guard let text = field.text, !text.isEmpty else {return}
        task?(text)
        navigationController?.popViewController(animated: true)
        }
        
        
    }
  


