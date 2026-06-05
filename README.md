# Spend Summary

A Flutter spend-tracking app with a monthly summary card, category breakdown, and recent transactions list.

## User Flow

1. User opens the app and lands on the **Spend Summary** screen
2. The **header card** shows the total monthly spend in ₹ and how it compares (% change) to the previous month
3. The **category row** lets the user scroll horizontally to see how much was spent per category — Food, Travel, Shopping, Entertainment, Health, and Utilities
4. Below that, the **Recent Transactions** list shows the 57 latest transactions with the merchant name, category, date, and amount
5. Tapping the **+ button** (bottom right) opens an add-transaction sheet where the user fills in:
   - Transaction name
   - Amount (₹)
   - Category (selected from a pill selector)
   - Date (picked from a date picker)
6. On tapping **Add Transaction**, the entry is saved and the screen updates instantly

## AI Tools Used

**Claude (Anthropic) via Claude Code**
I used Claude Sonnet as an AI assistant during development to help with implementation across various parts of the project — including data models, Hive persistence, BLoC state management, UI widgets, and clean-architecture structure. 
Claude also assisted with specific feature iterations such as the currency format, transaction list behaviour, and the add-transaction bottom sheet.
