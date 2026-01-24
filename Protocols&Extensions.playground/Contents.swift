import UIKit
// Protocols

// Example
protocol PrintDetails {
    func printDetails()
}

struct User1: PrintDetails {
    let name: String
    let age: Int
    let address: String

    func printDetails() {
        print("User name: \(name) of age \(age) from \(address)")
    }
}

struct Invoice: PrintDetails {
    let amount: Double

    func printDetails() {
        print("Amount is: \(amount)")
    }
}
let shreyas = User1(name: "Shreyas", age: 25, address: "Mangalore")
let shreyasInvoice = Invoice(amount: 5000)

shreyasInvoice.printDetails()
shreyas.printDetails()


// ***************************************************************************
// Properties - get and set implementation
protocol Vehicle {
    var speed: Int { get }
}

struct StructCar: Vehicle {
    var speed: Int
    
    func printDetails() {
        print("\(speed)")
    }
}

class ClassCar: Vehicle {
    var speed: Int
    
    init(speed: Int) {
        self.speed = speed
    }
    
    func printDetails() {
        print("\(speed)")
    }
}

protocol Editable {
    var name: String { get set }
}

struct StructUser: Editable {
    var name: String
    
    func printDetails() {
        print("\(name)")
    }
}

class ClassUser: Editable {
    var name: String
    
    init(name: String) {
        self.name = name
    }
    
    func printDetails() {
        print("\(name)")
    }
}

let classCar = StructCar(speed: 40)
var structCar = ClassCar(speed: 50)
classCar.printDetails()
structCar.printDetails()

let classUser = ClassUser(name: "ShreyasClass")
var structUser = StructUser(name: "ShreyasStruct")
classUser.name = "Shreyas_class"
structUser.name = "Shreyas_struct"
classUser.printDetails()
structUser.printDetails()


// ***************************************************************************
// Polymorphsim
protocol Payable {
    func pay(amount: Double)
}


struct CreditCard: Payable {
    func pay(amount: Double) {
        print("Paid \(amount) using CreditCard")
    }
}

struct UPI: Payable {
    func pay(amount: Double) {
        print("Paid \(amount) using UPI")
    }
}

struct AmazonWallet: Payable {
    func pay(amount: Double) {
        print("Paid \(amount) using AmazonWallet")
    }
}

func checkout(using method: Payable) {
    method.pay(amount: 500)
}


checkout(using: AmazonWallet())
checkout(using: UPI())


// ***************************************************************************
// Default Implementation of Protocol

protocol Mentee {
    func learn()
    func explore()
    func practice()
}

extension Mentee {
    func learn() {
        print("Learning")
    }
    func explore() {
        print("Exploring")
    }
    func practice() {
        print("Practicing")
    }
}


struct Shreyas: Mentee {
    let timeSpent: Int
    func practice() {
        print("I have spent \(timeSpent) hour(s)")
    }

    func explore() {
        print("I have been exploring since \(timeSpent) hours")
    }
}

let shreyasObject = Shreyas(timeSpent: 5)

shreyasObject.practice()
shreyasObject.learn()
shreyasObject.explore()


// ***************************************************************************
// Protocol composition (composition > Inheritance)
protocol Flyable {
    func fly()
}

protocol Swimmable {
    func swim()
}

struct Fish: Swimmable {
    let name: String
    func swim() {
        print("\(name) is Swimming")
    }
}

struct Bird: Flyable {
    let name: String
    func fly() {
        print("\(name) is Flying")
    }
}

struct Duck: Flyable, Swimmable {
    let name: String
    func swim() {
        print("\(name) is swimming")
    }

    func fly() {
        print("\(name) is flying")
    }
}


let eagle = Bird(name: "Eagle")
eagle.fly()

let myFish = Fish(name: "Nemo")
myFish.swim()

let duck = Duck(name: "Doodle")
duck.fly()
duck.swim()


// ***************************************************************************
//Example

protocol Loader {
    func load()
}

struct ImageLoader: Loader {
    func load() {
        print("Loading image")
    }
}

struct DataLoader: Loader {
    func load() {
        print("Loading Data")
    }
}

func startLoading(_ loader: Loader) {
    loader.load()
}

startLoading(DataLoader())
startLoading(ImageLoader())

//let isValid = "sdf@sdf".isValidEmail
let isValid = "sdf@sdf".isEmpty

extension String {
    var isValidEmail: Bool {
        contains("@")
    }
}

print(isValid)


// ***************************************************************************
// Extensions

//Normal way
for _ in 1...5 {
    print("Hello")
}

// Using Extensions
// Int as extension
extension Int {
    func times(_ action: () -> Void) {
        for _ in 0..<self {
            action()
        }
    }
}

3.times {
    print("Hello Shreyas")
}

let price: Double = 200

// Double as extension
extension Double {
    var formattedCurrency: String {
        "₹\(String(format: "%.2f", self))"
    }
}

print(price.formattedCurrency)


// ***************************************************************************
// CustomStringConvertible
// Example 1.
struct Rectangle: CustomStringConvertible{
var height : Int
var width: Int
    var description: String {
        return "height is \(height) and width is \(width)"
    }
}
let rect = Rectangle(height: 10, width: 10)
print(rect)             // height is 10 and width is 10


// Example 2.
struct User {
    let name: String
    let age: Int
}

extension User: CustomStringConvertible {
    var description: String {
        "\(name), \(age)"
    }
}

let user1 = User(name: "Shreyas", age: 25)
print(user1)
print(user1.description)
debugPrint(user1)


// Example 3.
struct Product {
    let quantity: Double
    let name: String
    let price: Double
}

extension Product: CustomStringConvertible {
    var description: String {
        "\(quantity) x \(name) - \((quantity * price + 2).formattedCurrency)."
    }
}

let p1 = Product(quantity: 10, name: "Apple", price: 20)
print(p1.description)
print(p1)
