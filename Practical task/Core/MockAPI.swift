//
//  MockAPI.swift
//  Practical task
//
//  Created by Shreeya on 06/10/25.
//

import Foundation

struct Placeholder: Codable {
    let name: String?
    let type: String?
    let value: String?
}

struct PostData: Codable {
    let caption: String?
}

struct Post: Codable {
    let id: String?
    let thumbnailURL: String?
    let scene: String?
    let caption: String?
    let placeholders: [Placeholder]?
    let post_data: PostData?
}
