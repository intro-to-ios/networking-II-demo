//
//  AddMemberView.swift
//  networking-II-demo
//
//  Created by Zain Bilal on 4/14/26.
//

import SwiftUI

struct AddMemberView: View {

    @Binding var members: [Member]
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var subteam = ""
    @State private var position = ""

    var body: some View {
        Form {
            Section("Member Info") {
                TextField("Name", text: $name)
                TextField("Subteam", text: $subteam)
                TextField("Position", text: $position)
            }

            Section {
                Button("Add Member") {
                    let member = Member(
                        name: name,
                        subteam: subteam,
                        position: position
                    )
                    
                    addMember(member: member)
                    
                    dismiss()
                }
                .disabled(name.isEmpty || subteam.isEmpty || position.isEmpty)
            }
        }
        .navigationTitle("New Member")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func addMember (member: Member) {
        Task {
            do {
                _ = try await NetworkManager.shared.addToRoster(member: member)
            }
        }
    }
}

#Preview {
    NavigationStack {
        AddMemberView(members: .constant([]))
    }
}
