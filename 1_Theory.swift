var currentHealth1 = 90
var currentHealth2: Int = 100

let inventoryItems, equipmentSlots, currentGold: Int

var activeQuest: String = "Retrieving the Cart!"
let questInfo = "I'm not sure you're ready for \(activeQuest)"
print(questInfo)

var dialogue = "The Innkeeper's Haven"

// String data ---------------------------------------------------------------------------------------------------------
dialogue.count
dialogue.isEmpty
dialogue.contains("s")

// Append and Insert ---------------------------------------------------------------------------------------------------
dialogue.append(contentsOf: ", weary travelers!")

// Remove and Split ----------------------------------------------------------------------------------------------------
dialogue.removeLast()
dialogue.removeFirst()
dialogue.removeAll()

// Split ---------------------------------------------------------------------------------------------------------------
dialogue.split(separator: ",")

// Conversion ----------------------------------------------------------------------------------------------------------
var currentGold_Double = 5.876
var currentGold_Integer: Int = Int(currentGold_Double)
// Conversion with operators -------------------------------------------------------------------------------------------
var bankDeposit_DefaultDouble = 37 + 5.678
var bankDeposit_Explicit = currentGold_Double + Double(currentGold_Integer)

// Booleans and Logical operators --------------------------------------------------------------------------------------
var isActive: Bool = false
var canMove = false
isActive != isActive
var playerControl = canMove && isActive
var playerControl2 = canMove || isActive

// Creating optionals --------------------------------------------------------------------------------------------------
var itemGathered: String? = "Pickaxe"
var isExchangeable: Bool?

// Array ---------------------------------------------------------------------------------------------------------------
var levelDifficulty1: [String] = []
var extraSyntax1: Array<String> = Array<String>()
var levelDifficulty2: [String] = ["Easy","Moderate","Hard"]

levelDifficulty2.count
levelDifficulty2.isEmpty
var mostDifficult = levelDifficulty2[2]
levelDifficulty2[2] = "Nightmare"

// Array manipulation
var characterClasses = ["Ranger", "Paladin", "Druid"]

characterClasses.append("Gunslinger")
characterClasses += ["Healer", "Berserker"]

characterClasses.insert("Beast Master", at: 2)
characterClasses.remove(at: 1)

characterClasses.reverse()
var reversedClasses = characterClasses.reversed()
characterClasses.sort()
var sortedClasses = characterClasses.sorted()

characterClasses.contains("Gunslinger")

var skillTree: [[String]] = [
    ["Attack+", "Barrage", "Heavy Hitter"],
    ["Guard+", "Evasion", "Run"]
]

var attackTreeSkill = skillTree[0][2] // <-- Heavy Hitter

// Dictionaries --------------------------------------------------------------------------------------------------------
var blacksmithShop: [String: Int] = [:] // hollow dictionary of String keys and Int values
var blacksmithShop2: [String: Int] = ["Bottle":10, "Shield":15, "Ocarina": 1000]

var shieldPrice = blacksmithShop2["Shield"] // access
blacksmithShop2["Bottle"] = 11 // change
blacksmithShop2["Tovel"] = 1 // add
let allKeys = blacksmithShop2.keys
let allKeysReadable = [String](blacksmithShop2.keys)
let allValues = [Int](blacksmithShop2.values)

var playerStats: [String: Int] = ["HP":100, "ATT":35, "GOLD":29]
var oldValue = playerStats.updateValue(30, forKey: "ATT") // update value
playerStats = ["Evasion": 12, "MP": 55] // change the whole content
playerStats["GOLD"] = nil // naive remove an element
var removedValue = playerStats.removeValue(forKey: "GOLD")

var questBord = [
    "Fetch Gemstones": [
        "Objective": "Retrieve 5 gemstones",
        "Secret": "Complete in under 5 minutes"
    ],
    "Defeat Big Boss": [
        "Objective": "Beat the boss",
        "Secret": "Win with 50% health"
    ]
]
var gemstoneObjective = questBord["Fetch Gemstones"]?["Objective"]

// Sets ----------------------------------------------------------------------------------------------------------------
var activeQuests0: Set<String> = ["Fetch Gemstones", "Big Boss", "The Undertaker", "Granny needs Firewood"]
var activeQuests1: Set = ["Fetch Gemstones", "Big Boss", "The Undertaker", "Granny needs Firewood"]
activeQuests0.insert("Only the Strong")
activeQuests0.remove("The Undertaker")
activeQuests0.contains("All-4-One")
activeQuests0.sorted()

var completedQuests: Set = ["Big boss", "All-4-One", "The Hereafter"]
var commonQuests = activeQuests0.intersection(completedQuests)
var differentQuests = activeQuests0.symmetricDifference(commonQuests)
var allQuests = activeQuests0.union(commonQuests)
var clippedQuests = activeQuests0.subtracting(commonQuests)

// Tuples --------------------------------------------------------------------------------------------------------------
var uppercutAttack: (String, Int, Bool) = ("Uppercut Smash", 25, true) // assign values
uppercutAttack.0
uppercutAttack.1
uppercutAttack.2
var (attack, damage, rechargeable) = uppercutAttack // assign name values
attack
damage
rechargeable

var shieldStomp: (name: String, damage: Int, rerchargeable: Bool)
shieldStomp.damage = 100

var planetSmash = (name:"Planet Smash", damage:45, rechargeable: true)

// For & In cycles------------------------------------------------------------------------------------------------------
let playerGreeting = "Hello"
let armorTypes = ["Heavy plate", "Hunter Gear", "Mages Robes"]
let weapons = ["Longsword":150, "Dagger":25, "Mace":75]

// strings and arrays
for stringCharacter in playerGreeting{
    print(stringCharacter)
}

for weaponValues in weapons.values{
    print weaponValues
}

for (weapon, damage) in weapons{
    print("\(weapon): \(damage)")
}

// ranges
for indexNumber in 1...10{
    print(indexNumber)
}

for indexNumber in 1..<10{
    print(indexNumber)
}

for armor in armorTypes[0...]{
    print(armor)
}

for armor in armorTypes[..<armorTypes.count]{
    print(armor)
}

// Repeat-While loops --------------------------------------------------------------------------------------------------
// (the while loop is the usual one)
var i = 5
repeat{
    i -= 1
    print("Hi")
} while i > 0

// Switch --------------------------------------------------------------------------------------------------------------
let initial = "H"
switch initial{
    case "H":
        print("H")
    case "A":
        print("A")
    default:
        print("default")
}

let hp = 30
let mp = 40
switch (hp,mp){
    case (15,10):
        print("H")
    case (1...15, 20..<25):
        print("range")
    case (10,1):
        print("Any")
    case (let localMP, let localHP) where localHP + localMP > 20:
        print(localHP, localMP)
    default:
        print("default")
}

// Guard ---------------------------------------------------------------------------------------------------------------
let shopItems = ["Magic wand":10, "Iron Helm":5, "Excalibur":1000]
let currentGold1 = 16

for(item, price) in shopItems{
    guard currentGold1 >= price else{
        print("You can't afford the \(item)")
        continue
    }
    print("Go ahead, the \(item) is yours for \(price)")
}

// Functions -----------------------------------------------------------------------------------------------------------
func findNearestAlly0() {
    print("Searching...")
}

func findNearestAlly1() -> String {
    return "Searching..."
}

func findNearestAlly2(level: Int) -> String {
    return "Searching...\(level)"
}

// overloading
func attackEnemy(){
    print("Any")
}
func attackEnemy(damage: Int){
    print("\(damage)")
}
func attackEnemy(damage: Double, weapon: String) -> Bool {
    let attackSuccess = true
    print("The damage with the weapon \(weapon) is \(damage)")
    return attackSuccess
}
attackEnemy()
attackEnemy(damage: 34)
var enemyDefeated = attackEnemy(damage: 36, weapon: "knife")

// functions as parameters
// (Int) -> Int
func computeBonusesDamage(baseDamage: Int) -> Int{
    return baseDamage * 4
}
func dealDamage(baseDamage: Int, bonusDamage: (Int) -> Int){
    let bonus = bonusDamage(baseDamage)
    print("Base Damage: \(baseDamage)\nBonus Damage: \(bonus)")
}
dealDamage(baseDamage: 55, bonusDamage: computeBonusesDamage)

// Closure -------------------------------------------------------------------------------------------------------------
var closure: () -> () = {}

var computeBonusDamage0: (Int) -> Int = {
    (base: Int) -> Int in
    return base * 4
}
var computeBonusDamage1 = {
    base in                                                                         // "in" as insert?
    return base * 4
}

// existing functions with closures
let highScores = [3212, 0, 1988, 722]
var ascendingSort = highScores.sorted { firstValue, secondValue in
    return firstValue < secondValue
}

// custom closures with functions
let partyMembers = ["Harrison", "Steven", "Bob the Noob"]

// type alias as a return value
typealias AttackTuple = (name: String, damage: Int, rechargeable: Bool)                         // <---
var sunStrike: AttackTuple =  ("Sun Strike", 35, false)
func levelUpAttack(baseAttack: AttackTuple) -> AttackTuple{
    let increasedAttack = AttackTuple(baseAttack.name, baseAttack.damage + 10, true)
    return increasedAttack
}
var powerdAttack = levelUpAttack(baseAttack: sunStrike)
print(powerdAttack)

// type alias as a function parameter
typealias ArrayClosure: ([String]) -> Void
func activeMembers(completion:  ArrayClosure){
    completion(partyMembers)
}
activeMembers { members in
    for name in members{
        print("\(name) is active")
    }
}

// Classes -------------------------------------------------------------------------------------------------------------

    // LEVEL OF ACCESS
    /*
        1) public
        2) internal
        3) fileprivate
        4) private
     */

class Adventurer {
    var name: String
    let maxHealth: Int
    var specialMove: String?

    // read only                                                                                            // <---
    var healthLost: Int{
    return maxHealth - health
    }
    // file private
    fileprivate var health: Int
    var Health: Int {
        get {
            return health
        }
        set {
            if (newValue <= 100){
                health = newValue
            }
        }
    }
    // static                                                                                                // <---
    static var maxActivePlayers = 10
    // variable                                                                                              // <--- A1
    class var credo: String{
        return "Defend the helpless"
    }

    init(name: String, maxHP: Int){                                                              // initializer function
        self.name = name
        self.maxHealth = maxHP
        self.health = maxHP
    }
    convenience init(name: String) {                                                                        // <---
        self.init(name: name, maxHP: 100)
    }

    func printStats(){
        print("Character: \(self.name), Max Health: \(self.health)/\(self.maxHealth)")
    }
}
var player1 = Adventurer(name: "Harrison", maxHP: 99)
var player2 = Adventurer(name: "Steven")
player1.printStats()
player2.printStats()

// Subclass ------------------------------------------------------------------------------------------------------------
class Ranger: Adventurer{
    var classAdvantage: String

    override class var credo: String{                                                                         // <--- A2
        return "To the King"
    }
    override func printStats() {
        print("\(self.name): Ranger, Advantage: \(self.classAdvantage)")
    }

    init(name: String, advantage: String) {
        self.classAdvantage = advantage
        super.init(name: name, maxHP: 150)
    }
}
Adventurer.credo
Ranger.credo

// Structures ----------------------------------------------------------------------------------------------------------
struct Level {
    let levelID: Int
    var levelObjectives: [String]
    var levelDescription: String {
        return "Level ID: \(self.levelID)"
    }
    init(id: Int, objectives: [String]){
        self.levelID = id
        self.levelObjectives = objectives
    }    
    func queryObjectives(){
        for objective in levelObjectives{
        print("\(objective)")
        }
    }
    mutating func completeObjectives(index: Int){                                                       // <---
        levelObjectives.remove(at: index)
    }
}
var objectives = ["Find the lost cat", "Collect all the gemstones", "Defeat the Big Boss"]
var level1 = Level(id: 1, objectives: objectives)

// ----------------------------------------------- ENUM ----------------------------------------------------------------
// declaring
enum GameState {
    case Completed, Initializing, LoadingData, Restarting
}
// storing and switching on an enum value
var currentState = GameState.Restarting
print("Current game stat is \(currentState)")
switch currentState{
    case .Completed:
        print("Completed")
    case.Initializing:
        print("Initializing")
    case .LoadingData:
        print("Loading player data...")
    default:
        print("Unknown state detected...")
}
// raw values
enum NonPlayableCharacters: String {
    case Villager = "Common, not much useful info there"
    case Blacksmith = "One per village, will have quest information"
    case Merchant = "No limit per village, will make your cool stuff"
}
var npc = NonPlayableCharacters.Blacksmith
print(npc.rawValue)
// associated values
enum PlayerState {
    case Alive
    case KO(level: Int)
    case Unknown(debugError: String)
    func evaluateCase(){
        switch self {
            case .Alive:
                print("Still kicking!")
            case .KO(level: let restartLevel):
                print("Sorry, back to \(restartLevel) for you...")
            case .Unknown(let message):
                print(message)
            default:
                print("Unknown state encountered")
        }
    }
}
PlayerState.KO(level: 1).evaluateCase()

// ------------------------------------------- PROTOCOLS ---------------------------------------------------------------
protocol Collectable {
    var name: String { get }
    var price: Int { get set }
    init(withName: String, startingPrice: Int)
    func collect() -> Bool
}

extension Collectable{
    var priceIncrease: Int{
        return self.price * 10
    }
    init(name: String){
        self.init(withName: name, startingPrice: 100)
    }
    func collect() -> Bool{
        print("Default item couldn't be collected...")
        return false
    }
}

protocol Usable{
        func use()
}

class Item: Collectable, Usable{
    var name: String
    var price: Int
    required init(withName: String, startingPrice: Int){
        self.name = withName
        self.price = startingPrice
    }
    func collect() -> Bool{
        print("Item collected!")
        return true
    }
    func use() {
        print("Item used!")
    }
}

let potion = Item(withName: "High Potion", startingPrice: 35)
potion.collect()
potion.use()

let antidote = Item(name: "Antidote")
antidote.price

extension String{
    func fancyDebug(){
        print("This string has \(self.count) characters")
    }
}
antidote.name.fancyDebug()

// --------------------------------------------- ERRORS ----------------------------------------------------------------
enum DataError: Error {
    case EmptyPath
    case InvalidPath
}

let playerDataPath = "/example/data.txt"

// throwing functions
func loadData(path: String) throws -> Bool? {
    guard path.contains("/") else{
        throw DataError.InvalidPath
    }
    guard !path.isEmpty else{
        throw DataError.EmptyPath
    }
    return true
}

// Do-Catch statements
do {
    try loadData(path: playerDataPath)
    print("Data fetch successful!")
} catch is DataError {
    print("Invalid or empty path detected...")
} catch {
    print("Unknown error detecting")
}

if let dataLoaded = try loadData(path: playerDataPath){
    print("Data fetch went just fine...")
}

// propagating errors
func propagateDataError() throws {
    try loadData(path: playerDataPath)
}
do {
    try propagateDataError()
    print("Propagated data fetch successful!")
} catch DataError.EmptyPath {
    print("Empty path detected...")
} catch DataError.InvalidPath {
    print("Invalid path detected...")
} catch {
    print("Unknown error...")
}

