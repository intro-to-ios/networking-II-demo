//
//  RosterView.swift
//  networking-II-demo
//
//  Created by Zain Bilal on 4/14/26.
//

import SwiftUI

struct RosterView: View {
    
    @State private var members: [Member] = []

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    Text("AppDev Roster")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.vertical, 30)
                    
                    ForEach(members) { member in
                        MemberTileView(member: member)
                        
                        Divider()
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        NavigationLink {
                            AddMemberView(members: $members)
                        } label: {
                            Image(systemName: "plus")
                        }
                    }
                }
                .safeAreaPadding(.bottom, 200)
                
            }
            
        }
        .refreshable {
            fetchRoster()
        }
        .onAppear{ // same as .task but remove the Task{} from fetch Roster
            fetchRoster()
        }
    }
    
    private func fetchRoster () {
        Task {
            do {
                members = try await NetworkManager.shared.fetchRoster()
            }
            catch {
                print("Error fetching roster: \(error.localizedDescription)")
            }
        }
    }
}

#Preview {
    RosterView()
}
