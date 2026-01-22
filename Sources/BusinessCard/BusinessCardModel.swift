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
}
