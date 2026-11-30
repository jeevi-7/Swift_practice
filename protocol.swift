// Creating a Protocol

protocol Employee {
    var name: String { get }
    func work()
}

// Struct conforming to a Protocol

struct Developer: Employee {

    var name: String

    func work() {
        print("\(name) is writing code")
    }
}

let developer = Developer(name: "Jeevi")

developer.work()


// Protocol with get and set

protocol BankAccount {
    var balance: Int { get set }
    func displayBalance()
}

struct SavingsAccount: BankAccount {
    var balance: Int

    func displayBalance() {
        print("Balance: \(balance)")
    }
}

var account = SavingsAccount(balance: 5000)

account.balance = 7000
account.displayBalance()
