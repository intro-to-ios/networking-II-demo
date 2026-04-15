//
//  NetworkManager.swift
//  networking-II-demo
//
//  Created by Zain Bilal on 4/14/26.
//

import Foundation

struct NetworkManager {
    static let shared = NetworkManager()
    
    private init () { }
    
    private let url = URL(string: "https://ios-course-backend.cornellappdev.com/api/members/")!
    
    func fetchRoster () async throws -> [Member] {
        let (data, _) = try await URLSession.shared.data(from: url) // Get json data

        let members = try JSONDecoder().decode([Member].self, from: data) // Decode json into type array of Member
        
        return members
    }
    
    func addToRoster (member: Member) async throws -> Member {
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(member)
        
        let (data, _) = try await URLSession.shared.data(for: request)
        let addedMember = try JSONDecoder().decode(Member.self, from: data)
        
        print("Successfully added member \(addedMember.name)")
        return addedMember
    }
}
