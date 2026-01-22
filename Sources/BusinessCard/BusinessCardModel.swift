//
//  File.swift
//  BusinessCard
//
//  Created by Arijit Sarkar on 22/01/26.
//

import Foundation

public struct BusinessCardModel: Sendable {
    let name: String
    let title: String
    let phoneNumber: String
    let email: String
    let website: String
    let address: String
    let logoURL: URL
    
    public init(name: String, title: String, phoneNumber: String, email: String, website: String, address: String, logoURL: URL) {
        self.name = name
        self.title = title
        self.phoneNumber = phoneNumber
        self.email = email
        self.website = website
        self.address = address
        self.logoURL = logoURL
    }
}
