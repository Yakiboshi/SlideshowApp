//
//  BigViewController.swift
//  SlideshowApp
//
//  Created by 焼星　指紋 on 2025/10/23.
//

import UIKit

class BigViewController: UIViewController {
    @IBOutlet weak var resultImageView: UIImageView!
    
    var x:UIImage?

    @IBAction func backAction(_ sender: Any) {
        dismiss(animated: true)
    }
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        resultImageView.image = x
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
