//
//  ViewController.swift
//  tic tac toe
//
//  Created by Selina M. on 25.04.2026.
//

import UIKit

class ViewController: UIViewController {

    var player = 1
    
    var arrayBoard = [0, 0, 0, 0, 0, 0, 0, 0, 0 ]
    
    var arrayWin = [[0, 1, 2], [3, 4, 5], [6, 7, 8], [0, 3, 6], [1, 4, 7], [2, 5, 8], [2, 4, 6], [0, 4, 8]]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }


    @IBAction func game(_ sender: UIButton) {
        print(sender.tag)
        
        if arrayBoard[sender.tag - 1] != 0 {
            return
        }
        
        arrayBoard[sender.tag - 1] = player
        
        if player == 1{
            sender.setBackgroundImage(UIImage(named: "x.png"), for: .normal)
            player = 2
        } else {
            sender.setBackgroundImage(UIImage(named: "o.png"), for: .normal)
            player = 1
        }
        
        var winFound = false
        
        
        for win in arrayWin{
            if arrayBoard[win[0]] != 0 && arrayBoard[win[0]] == arrayBoard[win[1]] && arrayBoard[win[1]] == arrayBoard[win[2]] && arrayBoard[win[2]] == arrayBoard[win[1]] {
                
                winFound = true
                
                 let winner = arrayBoard[win[0]] == 1 ? "X" : "O"
                print("\(winner) победил!")
                
                //print("X win!")
                
                let alert = UIAlertController(title: "\(winner) победил!", message: "Congratulations!", preferredStyle: .actionSheet)
                
                alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { UIAlertAction in
                    self.clearBoard()
                }))
                present(alert, animated: true)
                return
            }
        }
        
        if !winFound && !arrayBoard.contains(0) {
            showAlert(title: "Ничья!", message: "Попробуйте снова!")
                }
    }
    
    func showAlert(title: String, message: String){
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { UIAlertAction in
            self.clearBoard()
        }))
        present(alert, animated: true)
    }
    
    
    
    
    func clearBoard(){
        for i in 0...8 {
            let button = view.viewWithTag(i+1) as! UIButton
            button.setBackgroundImage(nil, for: .normal)
            
            arrayBoard[i] = 0
        }
        player = 1
    }
    
}

