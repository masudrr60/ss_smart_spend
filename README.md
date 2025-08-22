# Smart Spend - Flutter App

A Flutter expense tracking application built with MVC (Model-View-Controller) architecture and GetX for state management.

## Architecture Overview

📁 Project Structure

```
lib/
├── controllers/        # Business logic controllers
│   └── expense_controller.dart
├── dialogs/           # UI dialogs
│   ├── add_expense_dialog.dart
│   └── manage_budgets_dialog.dart
├── models/            # Data models
│   └── expense.dart
├── screens/           # UI screens (Views)
│   └── home_screen.dart
├── widgets/           # Reusable UI components
│   ├── expense_item.dart
│   └── summary_card.dart
├── login_screen.dart
├── main.dart
└── registration_screen.dart
```

#### **Models** (`lib/models/`)
- **Expense**: Simple data model for expense entries

#### **Views** (`lib/screens/`, `lib/widgets/`, `lib/dialogs/`)
- **HomeScreen**: Main expense tracking interface using GetView
- **LoginScreen & RegistrationScreen**: Authentication screens
- **Widgets**: Reusable UI components (SummaryCard, ExpenseItem)
- **Dialogs**: Modal dialogs for user input

#### **Controllers** (`lib/controllers/`)
- **ExpenseController**: Manages expense data and business logic
- Handles reactive state updates using GetX observables

### 🔧 Key Features
- **Reactive State Management**: Using GetX observables for automatic UI updates
- **Simple MVC Pattern**: Clean separation between UI, business logic, and data
- **GetX Integration**: Controller initialization and reactive UI updates

### 📱 Features
- Add and remove expenses
- Set monthly budget limits
- Track total spending and remaining funds
- Responsive UI with modern design

🛠️ Dependencies

- **get**: State management and dependency injection
- **intl**: Date formatting
- **uuid**: Unique ID generation

🔄 State Management Flow
1. **User Action** → View triggers controller method
2. **Controller** → Updates observable state
3. **UI** → Automatically updates via GetX observables



This implementation demonstrates a clean, simple Flutter architecture using MVC pattern with GetX for state management.
