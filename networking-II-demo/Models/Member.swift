//
//  Member.swift
//  networking-II-demo
//
//  Created by Zain Bilal on 4/14/26.
//

import Foundation

struct Member: Identifiable {
    var id: UUID = UUID() // Make the model identifiable so you loop over it with for each!
    let name: String
    let subteam: String
    let position: String
}

extension Member {

    static let dummyData = [
        Member(name: "Jay", subteam: "iOS", position: "Course Instructor"),
        Member(name: "Zain", subteam: "iOS", position: "Course Instructor"),
        Member(name: "Jiwon", subteam: "iOS", position: "Member"),
        Member(name: "Peter", subteam: "iOS", position: "iOS Goat"),
        Member(name: "Asen", subteam: "iOS", position: "Member"),
        Member(name: "Gabriel", subteam: "iOS", position: "Newbie"),
    ]

}
