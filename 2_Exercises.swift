// EXERCISE 6 ----------------------------------------------------------------------------------------------------------
enum ActionError: Error {
    case InsufficientMP
    case OutOfRange
    case UnknownError
}

func attackEnemy(mp: Int, distance: Double) throws -> Bool? {
    guard mp > 10 else{
        throw ActionError.InsufficientMP
    }
    guard distance < 5.89 else{
        throw ActionError.OutOfRange
    }
    return true // if both are passed
}

do {
    try attackEnemy(mp: 15, distance: 5)
    print("Attack landed!")
} catch ActionError.InsufficientMP {
    print("Sorry, you don't have enough MP for that one...")
} catch ActionError.OutOfRange {
    print("The enemy is too far away to hit...")
} catch ActionError.UnknownError {
    print("Not sure what happened there boss...")
} catch {
    print("Undefined error detected.")
}

if let attackSuccess = try? attackEnemy(mp: 55, distance: 5) {
    print("Attack success: \(attackSuccess)")
}

// EXERCISE 5 ----------------------------------------------------------------------------------------------------------
struct BonusEffect{
    var bonus: Int
}
class Item{
    var name: String
    var price: Int
    var secret: BonusEffect?
    init(name: String, price: Int){
        self.name = name
        self.price = price
    }
}
class Inventory{
    var storedItems: [Item]
    init(items: [Item]){
        self.storedItems = items
    }
}
var partyWideEffect = BonusEffect(bonus: 15)
var potion = Item(name: "Healing Potion", price: 35)
var antidote = Item(name: "Antidote", price: 15)
potion.secret = partyWideEffect
var inventory = Inventory(items: [potion, antidote])

if let itemPower = inventory.storedItems[0].secret?.bonus{
    print("Healing potion has a bonus effect of \(itemPower)")
} else{
    print("The item queried has no secred effect...")
}

// EXERCISE 4 ----------------------------------------------------------------------------------------------------------
typealias Attack = (name: String, damage: Int)
func attackEnemy(damage: Int) {
    return "Enemy hit for \(damage) damage!\n"
}
func attackEnemy(attack: Attack) -> String{
    return "You attacked with \(attack.name)\nEnemy hit for \(attack.damage)\n"
}
attackEnemy(damage: 90)
var message = attackEnemy(attack: ("Power Slam", 55))
print(message)
typealias AttackClosure = ([Attack]) -> Void
let playerActions = [("Miss Bomb",45), ("Rangers Eye",15), ("Fists of Fury",5)]
func fetchPlayerAttacks(closure: AttackClosure){
    closure(playerActions)
}
fetchPlayerAttacks { (attackOptions) in
    for (name, damage) in playerActions {
        print("\(name) willi hit for \(damage) if cast")
    }
}

// EXERCISE 3 ----------------------------------------------------------------------------------------------------------
var leftHandWeapon: String? = "Giant's Hammer"
var rightHandWeapon: String?
if let leftWeapon = leftHandWeapon, let rightWeapon = rightHandWeapon {
    print("Looks like \(leftWeapon) and \(rightWeapon) are an even match for me")
} else {
    print("I didn't bring enough hardware for this...")
}

var playerExp = ["Harrison":223, "Steven":489, "Bob the Noob":0]
for (name, exp) in playerExp{
    guard exp > 0 else{
        print("\(name), you need some serious help")
        continue
    }
    switch(exp){
        case 32:
            print("Looking good!")
        case 201...500:
            print("Getting better every day")
        case (let localExp) where localExp > 500:
            print("Level up")
        default:
            print("Corrupted data found")
    }

}

// EXERCISE 2 ----------------------------------------------------------------------------------------------------------
var shopItemsArray: [String] = ["Ps4","Xbox","Wii"]
var shopItemsDictionary: [String: Int] = ["Ps4":500 ,"Xbox":300, "Wii":150]
var isContained = shopItemsArray.contains("Switch")
shopItemsArray.insert("Switch", at: 3)
var selectedItem = shopItemsArray[2]
var selectedItemPrice = shopItemsDictionary[selectedItem]

var fullArmorSet: Set = ["Diamond Helm", "Diamond Armor", "Diamond Greaves", "Diamond Braces"]
var currentArmor: Set = ["Diamond Helm", "Diamond Braces"]
var missingPieces = fullArmorSet.subtracting(currentArmor)
var armorPiece = (name:"Diamond Braces", cost:55, canEquip:true)
armorPiece.canEquip
armorPiece.cost

// EXERCISE 1 ----------------------------------------------------------------------------------------------------------
var characterName = "Harrison"
var weaponClassification = "Hands + Fists"

characterName += " the Stealthy"

var currentMana = 75.9
var manaPercent = String(currentMana / 100)
var debugStats = "\(characterName)\n\nPrrfers: \(weaponClassification)\nCurrent Mana:\(manaPercent)"

var questAccepted = false
var canQuest = true

var questStatus = questAccepted && canQuest

debugStats.append(contentsOf: "\nQuesting: \(questStatus)")
print(debugStats)
