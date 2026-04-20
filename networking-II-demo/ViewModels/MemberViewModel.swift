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
    
    func fetchRoster () {
        Task {
            do {
                members = try await NetworkManager.shared.fetchRoster()
            }
            catch {
                print("Error fetching roster: \(error.localizedDescription)")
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
