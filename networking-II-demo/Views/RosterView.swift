//
//  RosterView.swift
//  networking-II-demo
//
//  Created by Zain Bilal on 4/14/26.
//

import SwiftUI

struct RosterView: View {
    
    @State private var members: [Member] = Member.dummyData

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
    }
}

#Preview {
    RosterView()
}
