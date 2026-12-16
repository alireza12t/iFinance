# iFinance

iFinance is a small SwiftUI app for iPhone and iPad that keeps your bank accounts, investments and credit cards in one place. You type in the numbers yourself. It doesn't connect to any bank, and the data is saved on the device with Realm.

It's an early project, and it's set up for Canadian banks and Canadian dollars.

## What it does

The app has four tabs.

- **Transactions:** lists your deposits and withdrawals. Tap the plus button to add one, then pick the account, investment account or credit card it belongs to. Saving it also updates the matching balances.
- **Accounts:** lists your banks. Tap the plus button to pick a bank from a built-in list, then add a chequing balance, dated investment values and credit cards. Tap an account to see its details, or swipe to delete it.
- **Summary:** shows your chequing, investment and debt totals, how much of each card's limit is used, and a line chart of each investment's values over time.
- **Settings:** shows the default currency (CAD). It also has buttons to delete all data, all transactions or all accounts.

## Requirements

- Xcode 16 or later. The project was created with Xcode 16.
- iOS or iPadOS 18.0 or later.
- An internet connection the first time you open the project, so Xcode can download Realm.

## Set up and run

1. Clone the repo and open `iFinance.xcodeproj` in Xcode.
2. Wait for Swift Package Manager to fetch the packages. The versions are pinned in `Package.resolved`.
3. To run on a real device, select the `iFinance` target, open Signing & Capabilities, and choose your own team. You'll also need to change the bundle identifier from `me.alireza.iFinance` to one of your own.
4. Pick a simulator or device and run the `iFinance` scheme.

There are no API keys, accounts or config files to set up.

## Project structure

```
iFinance/
  iFinanceApp.swift       App entry point
  ContentView.swift       The four tabs
  Model & Datavase/       Realm models, the bank list and the database wrapper
  Views/
    Accounts/             Account list, details and the add account form
    Transactions/         Transaction list and the add transaction form
    Settings/             Settings screen
    Custom Views/         Number input modifier and an unused custom tab bar
    SummaryView.swift     Totals, card usage and investment charts
  Extensions/             Currency formatter
iFinanceTests/            Unit test target
iFinanceUITests/          UI test target
```

## Built with

- Swift and SwiftUI
- Swift Charts for the investment chart
- [Realm Swift](https://github.com/realm/realm-swift) for local storage, added with Swift Package Manager

## Known limits

- **Debt signs aren't consistent.** Total Sum adds debt to your other balances, so a debt only lowers the total if you enter it as a negative number. But a withdrawal on a credit card adds a positive amount to its debt, and the card usage warnings only show for positive debt.
- **Investment deposits are saved as a new value.** The deposit amount becomes the latest balance. It isn't added to the old balance.
- **You can add each bank once,** and you can't edit an account after you save it.
- **CAD is the only currency.**
- **The delete buttons in Settings don't ask you to confirm.**
- **The test targets only have Xcode's template tests.**
- `PersistenceController.swift` is leftover Core Data code. The app doesn't use it.
