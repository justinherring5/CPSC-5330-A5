//
//  ViewController.swift
//  MyAdventure
//
//  Created by user284642 on 11/20/25.
//


import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet weak var background: UIImageView!
    @IBOutlet weak var buttonOne: UIButton!
    @IBOutlet weak var buttonTwo: UIButton!
    @IBOutlet weak var scoreLabel: UILabel!
    
    
    //Current scene
    private var currentScene: Scene = .beachStart
    
    //All scenes in the adventure
    private let adventureMap: [Scene: AdventureNode] = [
        
        //Scene 0 or start
        .beachStart: AdventureNode(
            story: "You have woken up on a strange island, hot, dehydrated, and confused. Can you survive!? Do you walk along the shore or head into the jungle path?",
            choice1Text: "Walk along the shore",
            choice2Text: "Enter the jungle",
            nextScene1: .caveEntrance,
            nextScene2: .forestPath,
            isEnding: false,
            isSuccess: false,
            backgroundName: "Scene1"
        ),
        
        //Scene 1 Cave entrance
        .caveEntrance: AdventureNode(
            story: "You find a dark cave and a small rowboat. What do you do?",
            choice1Text: "Explore the cave",
            choice2Text: "Take the boat",
            nextScene1: .villagers,
            nextScene2: .riverBoat,
            isEnding: false,
            isSuccess: false,
            backgroundName: "Scene2"
        ),
        
        //Scene 2 Forest path
        .forestPath: AdventureNode(
            story: "The jungle is thick and quiet. Ahead the path splits: one way looks safe, the other passes under a suspicious tree.",
            choice1Text: "Follow the safe path",
            choice2Text: "Walk under the tree",
            nextScene1: .villagers,
            nextScene2: .treeFall,
            isEnding: false,
            isSuccess: false,
            backgroundName: "Scene3"
        ),
        
        //Scene 3 Boat on river
        .riverBoat: AdventureNode(
            story: "You paddle up a narrow river. The current gets stronger!",
            choice1Text: "Turn toward village lights",
            choice2Text: "Keep going into the rapids",
            nextScene1: .villagers,
            nextScene2: .treeFall,
            isEnding: false,
            isSuccess: false,
            backgroundName: "Scene4"
        ),
        
        //Scene 4 Friendly villagers or good ending
        .villagers: AdventureNode(
            story: "You reach a friendly village. They feed you and help you get home. You win!",
            choice1Text: "Play again",
            choice2Text: nil,
            nextScene1: .beachStart,
            nextScene2: nil,
            isEnding: true,
            isSuccess: true,
            backgroundName: "Scene5"
        ),
        
        //Scene 5 Tree fall or bad ending
        .treeFall: AdventureNode(
            story: "A huge tree crashes down and blocks your way. You're stuck on the island... for now.",
            choice1Text: "Try again",
            choice2Text: nil,
            nextScene1: .beachStart,
            nextScene2: nil,
            isEnding: true,
            isSuccess: false,
            backgroundName: "Scene6"
        )
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateUI()
    }
    
    
    @IBAction func answerSubmitted(_ sender: UIButton) {
        let choice = (sender == buttonOne) ? 1 : 2
        goToNextScene(choice: choice)
    }

    private func goToNextScene(choice: Int) {
        guard let node = adventureMap[currentScene] else { return }

        let next: Scene?
        if choice == 1 {
            next = node.nextScene1
        } else {
            next = node.nextScene2
        }

        if let scene = next {
            currentScene = scene
            updateUI()
        }
    }

    private func updateUI() {
        guard let node = adventureMap[currentScene] else { return }

        questionLabel.text = node.story
        background.image = UIImage(named: node.backgroundName)

        if let t1 = node.choice1Text {
            buttonOne.setTitle(t1, for: .normal)
            buttonOne.isHidden = false
        } else {
            buttonOne.isHidden = true
        }

        if let t2 = node.choice2Text {
            buttonTwo.setTitle(t2, for: .normal)
            buttonTwo.isHidden = false
        } else {
            buttonTwo.isHidden = true
        }

        if node.isEnding {
            scoreLabel.isHidden = false
            scoreLabel.text = node.isSuccess ? "Ending: Success!" : "Ending: Unsuccessful :("
        } else {
            scoreLabel.isHidden = true
            scoreLabel.text = ""
        }
    }}
