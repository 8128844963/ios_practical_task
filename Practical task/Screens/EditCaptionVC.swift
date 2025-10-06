//
//  EditCaptionVC.swift
//  Practical task
//
//  Created by Shreeya on 06/10/25.
//

import UIKit

class EditCaptionVC: UIViewController {
    
//  MARK: Outlet Define
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var txtCaption: UITextView!
    @IBOutlet weak var btnSave: UIButton!
    
//  MARK: - Variables Define
    var onCaptionSaved: ((String) -> Void)?
    var currentCaption: String = ""
    
//  MARK: lifecycle Define
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
//  MARK: Button Action Define
    @IBAction func btnSaveTapped(_ sender: UIButton) {
        onCaptionSaved?(txtCaption.text)
        dismiss(animated: true)
    }
//  MARK: Function Define
    func setupUI() {
        lblTitle.text = "Edit Caption"
        txtCaption.text = currentCaption
        txtCaption.layer.borderColor = UIColor.gray.cgColor
        txtCaption.layer.borderWidth = 1
        txtCaption.layer.cornerRadius = 8
        
        btnSave.setTitle("Save", for: .normal)
        btnSave.backgroundColor = .systemBlue
        btnSave.setTitleColor(.white, for: .normal)
        btnSave.layer.cornerRadius = 10
        
        // For bottom sheet style
        if let sheet = sheetPresentationController {
            sheet.detents = [.medium(),.large()]
        }
    }
}
