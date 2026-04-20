//
//  MemberViewModel.swift
//  networking-II-demo
//
//  Created by Zain Bilal on 4/20/26.
//

import Observation
import Foundation

@Observable
class MemberViewModel {
    // No @Published wrappers needed! Just normal variables.
    var members: [Member] = []
    var status: Status = .idle
    
    func fetchRoster () {
        status = .loading
        let fetchTask = Task {
            // Why status = .loading not here?
            do {
                try await Task.sleep(for: .seconds(2))
                members = try await NetworkManager.shared.fetchRoster()
                status = .fetched
            }
            catch {
                print("Error fetching roster: \(error.localizedDescription)")
                status = .error
            }
        }
        
        Task{
            try await Task.sleep(for: .seconds(3))
            
            if (status == .loading){
                fetchTask.cancel()
                
                status = .error
            }
        }
    }
    
    func addMember (member: Member) {
        Task {
            do {
                _ = try await NetworkManager.shared.addToRoster(member: member)
            }
        }
    }
}

enum Status {
    case idle
    case loading
    case fetched
    case error
}
