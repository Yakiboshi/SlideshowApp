//
//  ViewController.swift
//  SlideshowApp
//
//  Created by 焼星　指紋 on 2025/10/23.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var imageView: UIImageView!
    
    @IBOutlet weak var nextButton: UIButton!
    
    @IBOutlet weak var backButton: UIButton!
    
    @IBOutlet weak var backgroundImageView: UIImageView!
    var timer: Timer?
    var currentIndex = 0
    var isRunning = false
    
    let images = [
        UIImage(named:"image1"),
        UIImage(named:"image2"),
        UIImage(named:"image3")
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        imageView.image = images.first!
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(imageTapped))
        imageView.addGestureRecognizer(tapGesture)
    }
    
    @objc func imageTapped(_ sender: Any){
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let nextVC = storyboard.instantiateViewController(withIdentifier: "BigViewController") as? BigViewController{
            //navigationController?.pushViewController(nextVC, animated: true)
            nextVC.x = images[currentIndex]!
            self.present(nextVC, animated: true, completion: nil)
        }
        
    }
    
    //override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        
    //    let bigViewController: BigViewController = segue.destination as! BigViewController
        
        //bigViewController.x = images[currentIndex]!
    //}
    
    
    
    @IBAction func toggleButton(_ sender: Any) {
        if isRunning {
            stopTimer()
        } else {
            startTimer()
        }
        isRunning.toggle()
        
        
    }
    
    func startTimer(){
        timer = Timer.scheduledTimer(timeInterval: 2.0,target: self,selector: #selector(updateImage),userInfo: nil, repeats: true)
        
        backButton.isEnabled = false
        backButton.alpha = 0.5
        nextButton.isEnabled = false
        nextButton.alpha = 0.5
        
    }
    
    func stopTimer(){
        timer?.invalidate()
        timer = nil
        
        backButton.isEnabled = true
        backButton.alpha = 1.0
        nextButton.isEnabled = true
        nextButton.alpha = 1.0
    }
    
    @objc func updateImage(){
        guard !images.isEmpty else { return }
        currentIndex += 1
        
        if currentIndex >= 3 {
            currentIndex = 0
        }
        imageView.image = images[currentIndex]
    }
    
    @IBAction func backButton(_ sender: Any) {
        if currentIndex == 0 {
            currentIndex = 2
        }else{
            currentIndex -= 1
        }
        imageView.image = images[currentIndex]
    }
    
    @IBAction func nextButton(_ sender: Any) {
        if currentIndex == 2 {
            currentIndex = 0
        }else{
            currentIndex += 1
        }
        imageView.image = images[currentIndex]
    }
    
    
}

