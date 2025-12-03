import UIKit

struct Task {
    var title: String
    var isDone: Bool
}

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate {

    // UI connections
    @IBOutlet weak var taskTextField: UITextField!
    @IBOutlet weak var tableView: UITableView!

    // Data model
    var tasks: [Task] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.dataSource = self
        tableView.delegate = self

        taskTextField.delegate = self
    }

    // Add Task button tapped
    @IBAction func addTaskTapped(_ sender: UIButton) {
        guard let text = taskTextField.text,
              !text.trimmingCharacters(in: .whitespaces).isEmpty else {
            return
        }

        let newTask = Task(title: text, isDone: false)
        tasks.append(newTask)
        tableView.reloadData()
        taskTextField.text = ""
    }

    

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tasks.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "TaskCell", for: indexPath)

        // label inside the cell (tag = 1)
        if let titleLabel = cell.viewWithTag(1) as? UILabel {
            let task = tasks[indexPath.row]
            titleLabel.text = task.title

            
            titleLabel.textColor = task.isDone ? .secondaryLabel : .label
        }

        cell.accessoryType = tasks[indexPath.row].isDone ? .checkmark : .none

        return cell
    }



    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tasks[indexPath.row].isDone.toggle()
        tableView.reloadRows(at: [indexPath], with: .automatic)
    }

    func tableView(_ tableView: UITableView,
                   commit editingStyle: UITableViewCell.EditingStyle,
                   forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            tasks.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
        }
    }


    // press return on keyboard = add task
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        addTaskTapped(UIButton())
        textField.resignFirstResponder()
        return true
    }
}

