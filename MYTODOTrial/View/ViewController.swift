//
//  ViewController.swift
//  MYTODOTrial
//
//  Created by TaqieAllah on 22/12/2026.
//

import UIKit

class ViewController: UIViewController {
    var tasks = [String]()
    @IBOutlet weak var tableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        tasks = UserDefaults.standard.stringArray(forKey: "tasks") ?? []
        tableView.delegate = self
        tableView.dataSource = self
        title = "To Do Tasks"
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "add", style: .done, target: self, action: #selector(addNewTask))
    }

    @objc func addNewTask(){
        guard let vc = storyboard?.instantiateViewController(withIdentifier: "new") as? NewTaskViewController else { return }
            navigationController?.pushViewController(vc, animated: true) as? NewTaskViewController
            vc.task = {[weak self] task in
                guard let self else {return}
                self.tasks.append(task)
                UserDefaults.standard.set(tasks, forKey: "tasks")
                self.tableView.reloadData()
            }
            
        }
    }


extension ViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        if let vc = storyboard?.instantiateViewController(withIdentifier: "details") as? TaskDetailsViewController {
            vc.task = tasks[indexPath.row]
            
            //MARK: Delet with closure
            vc.onDelet = {[weak self] in
                guard let self else {return}
                self.tasks.remove(at: indexPath.row)
                UserDefaults.standard.set(tasks, forKey: "tasks")
                self.tableView.reloadData()
            }
            navigationController?.pushViewController(vc, animated: true)

        }
        
    }
}
extension ViewController: UITableViewDataSource {
    public func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tasks.count
    }
    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = tasks[indexPath.row]
        
        
        return cell
    }
    //MARK: Delet with swap
//    func tableView(_ tableView: UITableView,
//                   commit editingStyle: UITableViewCell.EditingStyle,
//                   forRowAt indexPath: IndexPath) {
//        guard editingStyle == .delete else { return }
//        
//        tasks.remove(at: indexPath.row)                          // 1. remove the data
//        tableView.deleteRows(at: [indexPath], with: .automatic)
//    }
}
