//
//  HomeVC.swift
//  Practical task
//
//  Created by Shreeya on 06/10/25.
//

import UIKit
import IMGLYCore
import SwiftUI
import IMGLYDesignEditor

class HomeVC: UIViewController {
    
//    MARK: Variable Define
    
    var postData: Post?
    
//    MARK: Lifecycle Define
    
    override func viewDidLoad() {
        super.viewDidLoad()
        loadJSON()
    }
//    MARK: Button Action Define
    @IBAction func btnOpenEditorClick(_ sender: UIButton) {
        let engineSettings = EngineSettings(license: Constants.licenseKey,
                                            userID: "")
        
        let editorVC = UIHostingController(rootView:
                                            NavigationView {
            DesignEditor(engineSettings)
        }
            .navigationViewStyle(.stack)
        )
        editorVC.modalPresentationStyle = .fullScreen
        present(editorVC, animated: true)
        
    }
    @IBAction func btnOpenBottomSheet(_ sender: UIButton) {
        let currentCaption = postData?.caption ?? ""
//
//        let bottomSheet = EditCaptionBottomSheet(currentCaption: currentCaption)
//        bottomSheet.onCaptionSaved = { newCaption in
//            print("Updated caption:", newCaption)
//        }
//
//        if let sheet = bottomSheet.sheetPresentationController {
//            sheet.detents = [.medium(), .large()]
//            sheet.prefersGrabberVisible = true
//            sheet.preferredCornerRadius = 20
//        }
//
//        present(bottomSheet, animated: true)
        
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        guard let vc = storyboard.instantiateViewController(withIdentifier: "EditCaptionVC") as? EditCaptionVC else { return }
        vc.currentCaption = currentCaption
        vc.onCaptionSaved = { newCaption in
            print("Updated caption: \(newCaption)")
        }
        vc.modalPresentationStyle = .pageSheet
        present(vc, animated: true)
    }
    //    MARK: Function Define
    private func loadJSON() {
        guard let url = Bundle.main.url(forResource: "sample_post", withExtension: "json") else {
            print("json not found in bundle.")
            return
        }
        do {
            let data = try Data(contentsOf: url)
            let post = try JSONDecoder().decode(Post.self, from: data)
            self.postData = post
        } catch {
            print("Failed to load JSON:", error)
        }
    }
}
