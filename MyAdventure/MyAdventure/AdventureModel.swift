//
//  AdventureModel.swift
//  MyAdventure
//
//  Created by Jeremy Douds on 2/6/26.
//

import UIKit

struct AdventureChoice {
    let title: String
    let nextID: String
}

struct AdventureNode {
    let id: String
    let title: String
    let story: String
    let choices: [AdventureChoice]
    let isEnding: Bool
    let didWin: Bool?
    let imageName:  String?
    let themeColor: UIColor

}

final class AdventureStore {
    let nodes: [String: AdventureNode]

    init() {
        nodes = Self.build()
    }

    func node(withID id: String) -> AdventureNode {
        nodes[id] ?? nodes["start"]!
    }

    private static func build() -> [String: AdventureNode] {
        [
            "start": AdventureNode(
                id: "start",
                title: "MyAdventure",
                story: "Your drone crashed in the woods. The sun is dropping. What do you do first?",
                choices: [
                    AdventureChoice(title: "Follow the GPS trail", nextID: "gps"),
                    AdventureChoice(title: "Ask a park ranger for help", nextID: "ranger"),
                    AdventureChoice(title: "Rush into the woods randomly", nextID: "random")
                ],
                isEnding: false,
                didWin: nil,
                imageName: "start_forest",
                themeColor: .systemGreen
            
            ),

            "gps": AdventureNode(
                id: "gps",
                title: "GPS Trail",
                story: "The GPS leads to a creek. The signal is stronger on the other side.",
                choices: [
                    AdventureChoice(title: "Cross the creek carefully", nextID: "cross"),
                    AdventureChoice(title: "Walk along the creek bank", nextID: "bank")
                ],
                isEnding: false,
                didWin: nil,
                imageName: "gps_creek",
                themeColor: .systemTeal
            ),

            "ranger": AdventureNode(
                id: "ranger",
                title: "Ranger Station",
                story: "The ranger offers two routes: a marked trail or a shortcut through thick brush.",
                choices: [
                    AdventureChoice(title: "Take the marked trail", nextID: "trail"),
                    AdventureChoice(title: "Take the shortcut", nextID: "brush")
                ],
                isEnding: false,
                didWin: nil,
                imageName: "ranger_station",
                themeColor: .systemOrange
            ),

            "random": AdventureNode(
                id: "random",
                title: "Bad Idea",
                story: "You get turned around. It’s getting dark and your phone battery is low.",
                choices: [
                    AdventureChoice(title: "Backtrack slowly", nextID: "trail"),
                    AdventureChoice(title: "Keep pushing deeper", nextID: "lost_end")
                ],
                isEnding: false,
                didWin: nil,
                imageName: "",
                themeColor: .systemBlue
            ),

            "cross": AdventureNode(
                id: "cross",
                title: "Creek Crossing",
                story: "You spot the drone in the distance! But you hear thunder.",
                choices: [
                    AdventureChoice(title: "Grab it fast and leave", nextID: "win_end"),
                    AdventureChoice(title: "Try to repair it here", nextID: "storm_end")
                ],
                isEnding: false,
                didWin: nil,
                imageName: "gps_creek",
                themeColor: .systemBlue
            ),

            "bank": AdventureNode(
                id: "bank",
                title: "Creek Bank",
                story: "The bank is muddy. You slip and your phone goes into the water.",
                choices: [
                    AdventureChoice(title: "Continue without the phone", nextID: "lost_end"),
                    AdventureChoice(title: "Return to the trail", nextID: "trail")
                ],
                isEnding: false,
                didWin: nil,
                imageName: "gps_creek",
                themeColor: .systemBrown
            ),

            "trail": AdventureNode(
                id: "trail",
                title: "Marked Trail",
                story: "You stay oriented and find a sign pointing to the GPS coordinates.",
                choices: [
                    AdventureChoice(title: "Follow the sign", nextID: "cross"),
                    AdventureChoice(title: "Stop and wait for help", nextID: "wait_end")
                ],
                isEnding: false,
                didWin: nil,
                imageName: "start_forest",
                themeColor: .systemGreen,
            ),

            "brush": AdventureNode(
                id: "brush",
                title: "Thick Brush",
                story: "You push through briars and hear something moving nearby.",
                choices: [
                    AdventureChoice(title: "Make noise and keep moving", nextID: "lost_end"),
                    AdventureChoice(title: "Turn back immediately", nextID: "trail")
                ],
                isEnding: false,
                didWin: nil,
                imageName: "start_forest",
                themeColor: .systemGreen
            ),

            "win_end": AdventureNode(
                id: "win_end",
                title: "Success! 🎉",
                story: "You recover the drone and make it back before the storm hits.",
                choices: [],
                isEnding: true,
                didWin: true,
                imageName: "success",
                themeColor: .systemMint
            ),

            "lost_end": AdventureNode(
                id: "lost_end",
                title: "Unsuccessful 😬",
                story: "You’re lost and it’s too dark to continue safely. You call it off and head back later.",
                choices: [],
                isEnding: true,
                didWin: false,
                imageName: "lost",
                themeColor: .systemGray
            ),

            "storm_end": AdventureNode(
                id: "storm_end",
                title: "Unsuccessful ⛈️",
                story: "Lightning gets close. You abandon the drone to stay safe.",
                choices: [],
                isEnding: true,
                didWin: false,
                imageName: "storm",
                themeColor: .systemIndigo,
                
            ),

            "wait_end": AdventureNode(
                id: "wait_end",
                title: "Unsuccessful 🕒",
                story: "Help arrives… but night falls first. The drone is unreachable until morning.",
                choices: [],
                isEnding: true,
                didWin: false,
                imageName: "lost",
                themeColor: .systemBrown
            )
        ]
    }
}
