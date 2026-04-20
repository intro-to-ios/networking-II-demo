//
//  RosterView.swift
//  networking-II-demo
//
//  Created by Zain Bilal on 4/14/26.
//

import SwiftUI

struct RosterView: View {
    
    @State var viewModel = MemberViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    Text("AppDev Roster")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.vertical, 30)
                    
                    ForEach(viewModel.members) { member in
                        MemberTileView(member: member)
                        
                        Divider()
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        NavigationLink {
                            AddMemberView()
                        } label: {
                            Image(systemName: "plus")
                        }
                    }
                }
                .safeAreaPadding(.bottom, 200)
                
            }
            
        }
        .refreshable {
            viewModel.fetchRoster()
        }
        .onAppear{ // same as .task but remove the Task{} from fetch Roster
            viewModel.fetchRoster()
        }
    }
}

#Preview {
    RosterView()
}
