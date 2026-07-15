
import Foundation

enum AccountType {
    case savings
    case current
}

struct BankAccountModel {
    
    private let accountNumber = UUID().uuidString
    private let ownerName: String
    private var balance: Int
    private let accountType: AccountType
    private var isActive: Bool
    
    init(ownerName: String, balance: Int, accountType: AccountType, isActive: Bool) {
        self.ownerName = ownerName
        self.balance = balance
        self.accountType = accountType
        self.isActive = isActive
    }
    
    func printAccountDetail() {
        print("Account Number: \(accountNumber)\nOwner Name: \(ownerName)\nBalance: \(balance)\nAccount Type: \(accountType)\nActive: \(isActive)")
    }
    
    mutating func changeActivationStatus() {
        isActive.toggle()
    }
    
    mutating func deposit(amount: Int) {
        balance += amount
        print("New Balance: \(balance)")
    }
    
    mutating func withdraw(amount: Int) {
        let newBalance = balance - amount
        if newBalance < 0 {
            print("Insufficient funds in the account")
            return
        }
        balance = newBalance
        print("New Balance: \(balance)")
    }
    
}


var bankAccount = BankAccountModel(ownerName: "Mohamed", balance: 3000, accountType: .savings, isActive: true)

bankAccount.printAccountDetail()
bankAccount.changeActivationStatus()

bankAccount.deposit(amount: 600)
bankAccount.withdraw(amount: 4000)
bankAccount.withdraw(amount: 2000)
