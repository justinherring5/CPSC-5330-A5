//
//  Question.swift
//  QuizApp_Completed
//

import Foundation

//All the scenes
enum Scene {
    case beachStart
    case caveEntrance
    case forestPath
    case riverBoat
    case villagers
    case treeFall
}

//Data for different scenes
struct AdventureNode {
    let story: String
    let choice1Text: String?
    let choice2Text: String?
    let nextScene1: Scene?
    let nextScene2: Scene?
    let isEnding: Bool
    let isSuccess: Bool
    let backgroundName: String
}
