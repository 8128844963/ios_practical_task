//
//  EditCaptionBottomSheet.swift
//  Practical task
//
//  Created by Shreeya on 06/10/25.
//

import Foundation
import UIKit

class EditCaptionBottomSheet: UIViewController {
    
    
    
    
    
    var onCaptionSaved: ((String) -> Void)?
    private var textField = UITextView()
    private var currentCaption: String

    init(currentCaption: String) {
        self.currentCaption = currentCaption
        super.init(nibName: nil, bundle: nil)
        modalPresentationStyle = .pageSheet
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        let label = UILabel(frame: CGRect(x: 20, y: 20, width: 200, height: 25))
        label.text = "Edit Caption"
        label.font = .boldSystemFont(ofSize: 18)
        view.addSubview(label)

        textField.frame = CGRect(x: 20, y: 60, width: view.frame.width - 40, height: 120)
        textField.text = currentCaption
        textField.layer.borderColor = UIColor.gray.cgColor
        textField.layer.borderWidth = 1
        textField.layer.cornerRadius = 8
        view.addSubview(textField)

        let saveButton = UIButton(type: .system)
        saveButton.setTitle("Save", for: .normal)
        saveButton.frame = CGRect(x: 20, y: 200, width: view.frame.width - 40, height: 50)
        saveButton.backgroundColor = .systemBlue
        saveButton.setTitleColor(.white, for: .normal)
        saveButton.layer.cornerRadius = 10
        saveButton.addTarget(self, action: #selector(saveTapped), for: .touchUpInside)
        view.addSubview(saveButton)
    }

    @objc private func saveTapped() {
        onCaptionSaved?(textField.text)
        dismiss(animated: true)
    }
}
