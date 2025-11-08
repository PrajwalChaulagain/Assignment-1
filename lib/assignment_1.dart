
// INTERFACE (Defines a capability)
abstract interface class InterestBearer {
  void applyInterest();
}

// BASE CLASS
abstract class BankAccount {
  final String accountHolder; // fixed
  double balance;             // value can change

  BankAccount(this.accountHolder, this.balance);

  void deposit(double amount);
  void withdraw(double amount);

  void checkBalance() {
    print('${accountHolder}\'s balance: \$${balance.toStringAsFixed(2)}');
  }
}

// ----------------SAVINGS ACCOUNT----------------------------------
class SavingsAccount extends BankAccount implements InterestBearer {
  static const interestRate = 0.02;

  SavingsAccount(super.accountHolder, super.balance);

  @override
  void deposit(double amount) {
    balance += amount;
    print('Savings deposit: +\$${amount.toStringAsFixed(2)}');
  }

  @override
  void withdraw(double amount) {
    if (balance >= amount) {
      balance -= amount;
      print('Savings withdrawal: -\$${amount.toStringAsFixed(2)}');
    } else {
      print('Savings: Insufficient funds.');
    }
  }

  @override
  void applyInterest() {
    double interest = balance * interestRate;
    balance += interest;
    print('Interest applied: +\$${interest.toStringAsFixed(2)}');
  }
}

//--------------------CHECKING ACCOUNT----------------------------------
class CheckingAccount extends BankAccount {
  static const overdraftFee = 35.0;

  CheckingAccount(super.accountHolder, super.balance);

  @override
  void deposit(double amount) {
    balance += amount;
    print('Checking deposit: +\$${amount.toStringAsFixed(2)}');
  }

  @override
  void withdraw(double amount) {
    balance -= amount;
    print('Checking withdrawal: -\$${amount.toStringAsFixed(2)}');

    if (balance < 0) {
      balance -= overdraftFee;
      print('OVERDRAFT ALERT! \$${overdraftFee.toStringAsFixed(2)} fee applied.');
    }
  }
}

// PREMIUM ACCOUNT (inherits + applies interest)
class PremiumAccount extends BankAccount implements InterestBearer {
  static const minBalance = 10000;
  static const interestRate = 0.05;

  PremiumAccount(super.accountHolder, super.balance);

  @override
  void deposit(double amount) {
    balance += amount;
  }

  @override
  void withdraw(double amount) {
    if (balance - amount < minBalance) {
      print('Premium: Must maintain minimum balance of \$10,000');
      return;
    }
    balance -= amount;
  }

  @override
  void applyInterest() {
    balance += balance * interestRate;
  }
}


void main() {
  final alice = SavingsAccount('Alice', 1000.0);
  final bob = CheckingAccount('Bob', 500.0);

  print('--- Initial Balances ---');
  alice.checkBalance();
  bob.checkBalance();
  print('------------------------\n');

  alice.deposit(200.0);
  bob.withdraw(550.0);
  alice.withdraw(50.0);

  print('\n--- Applying Interest ---');
  alice.applyInterest();

  print('\n--- Final Balances ---');
  alice.checkBalance();
  bob.checkBalance();
}