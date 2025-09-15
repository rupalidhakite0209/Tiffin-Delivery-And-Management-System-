//
//  APIService.swift
//  Tiffin Delivery And Managment
//
//  Created by jitendra sharma on 09/08/24.
//

import Foundation

import Alamofire

class APIService {
    static let shared = APIService()
    private let baseURL = "http://localhost:8444"
    
    func login(email: String, password: String, completion: @escaping (Result<User, Error>) -> Void) {
        let url = "\(baseURL)/users/login"
        let parameters: [String: Any] = ["email": email, "password": password]
        
        AF.request(url, method: .post, parameters: parameters, encoding: JSONEncoding.default)
            .validate()
            .responseDecodable(of: User.self) { response in
                switch response.result {
                case .success(let user):
                    completion(.success(user))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }
    
    func fetchOrders(completion: @escaping (Result<[DaywiseOrder], Error>) -> Void) {
        let url = "\(baseURL)/daywise-orders"
        
        AF.request(url, method: .get)
            .validate()
            .responseDecodable(of: [DaywiseOrder].self) { response in
                switch response.result {
                case .success(let orders):
                    completion(.success(orders))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }
}

