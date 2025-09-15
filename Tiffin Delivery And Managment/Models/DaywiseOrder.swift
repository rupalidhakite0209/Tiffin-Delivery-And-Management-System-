//
//  DaywiseOrder.swift
//  Tiffin Delivery And Managment
//
//  Created by jitendra sharma on 09/08/24.
//

import Foundation

struct DaywiseOrder: Codable {
    let doId: Int
    let orderId: Int
    let date: String
    let session: String
    let requirement: Int
    let status: String
    let deliveryBoyId: Int
}
