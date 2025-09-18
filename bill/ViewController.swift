import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var tipPercent: UILabel!
    
    @IBOutlet weak var totalAmount: UILabel!
    
    @IBOutlet weak var tipSlider: UISlider!
    
    @IBOutlet weak var tipAmount: UILabel!
    
    @IBOutlet weak var peopleCount: UILabel!
    
    @IBOutlet weak var counter: UISegmentedControl!
    
    @IBOutlet weak var personalBill: UILabel!
    
    @IBOutlet weak var amount: UITextField!
    
   
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tipSlider.minimumValue = 0
        tipSlider.maximumValue = 100
        
        tipAmount.text = "0"
        tipPercent.text = "0"
        
        amount.text = "0"
        
        totalAmount.text = "0"
        
        peopleCount.text = "1"
        
        personalBill.text = totalAmount.text
        
        //let amountValue = Int(amount.text ?? "0") ?? 0
        
    }
    
        @IBAction func TipSlider(_ sender: UISlider) {
            let sliderValue = sender.value
            tipPercent.text = String(format: "%.0f%%", sliderValue)
            let amountValue = Double(amount.text ?? "0") ?? 0
            let tip = Double(sliderValue) * amountValue / 100
            tipAmount.text = String(format: "%.f", tip)
        }
        
        @IBAction func Counter(_ sender: UISegmentedControl) {
            
        }
        
    func result() {
        let amountValue = Int(amount.text ?? "0") ?? 0
        let sliderValue = Int(tipPercent.text ?? "0") ?? 0
        let TotalAmount = amountValue + sliderValue
        totalAmount.text = String(format: "%.2f", TotalAmount )
    }
        
    }


