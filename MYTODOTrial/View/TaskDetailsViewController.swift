//
//  TaskDetailsViewController.swift
//  MYTODOTrial
//
//  Created by TaqieAllah on 22/12/2026.
//

import UIKit

class TaskDetailsViewController: UIViewController {
    var task: String?
    var onDelet:(() -> Void)?
    @IBOutlet weak var labelDetails: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        labelDetails.text = task
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Delet", style: .plain, target: self, action: #selector(deleteTap))

    }
    @objc func deleteTap(){
        let alert = UIAlertController(title: "Alert", message: "Are you Sure for removing", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        alert.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: { (_) in
            self.onDelet?()
            self.navigationController?.popViewController(animated: true)

        }))
        present(alert, animated: true)
        
        
    }

   

}
