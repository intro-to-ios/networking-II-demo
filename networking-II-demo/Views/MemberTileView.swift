//
//  MemberTileView.swift
//  networking-II-demo
//
//  Created by Zain Bilal on 4/14/26.
//

import SwiftUI

struct MemberTileView: View {
    
    let member: Member
    
    var body: some View {
        
        HStack {
            
            Text("\(member.name)")
                .font(.title)
                .fontWeight(.bold)
            
            Spacer()
            
            VStack {
                Text("\(member.subteam)")
                
                Spacer()

                Text("\(member.position)")
            }
            
        }
        .frame(height: 50)
        .padding()
    }
}

#Preview {
    MemberTileView(member: Member.dummyData[0])
}
