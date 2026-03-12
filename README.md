# Agency Banking App

A Flutter mobile application for 3Line, designed to provide seamless, beautiful transaction process for Agents to customer.

## Architecture

The app follows a modular architecture using the Flutter framework. It separates concerns into core layers:

- **Presentation Layer:** UI built with Flutter widgets and state management (Provider), uses Get It for (DI) and GoRouter for (Nav)
- **Domain Layer:** Business logic and use cases.
- **Data Layer:** Handles API calls, secure local storage, and data models.

## Configurations

### Build Environments and Flavours

The project architecture is designed to support multiple flavours or schemas (iOS) with easy platform configuration steps.

Flavours are configured in `pubspec.yaml` and platform-specific files (`android/app/build.gradle`, `ios/Runner.xcodeproj`).

### VS Code Launch Configurations

To run the app using VS Code:

1. Open the Command Palette (`Cmd+Shift+P`).
2. Select a launch configuration (e.g., `Dev (Debug)`,).
3. Choose the desired flavour/environment.

```
{
  "version": "0.2.0",
  "configurations": [
    // ==========================================
    // DEBUG MODES (Use for coding & hot reload)
    // ==========================================
    {
      "name": "Dev (Debug)",
      "request": "launch",
      "type": "dart",
      "program": "lib/main.dart",
      "args": ["--dart-define-from-file=.api-keys-dev.json"]
    }
  ]
}

```

Launch configurations are defined in `.vscode/launch.json`.

### Security

create a .json file and a

```
{
"BASE_URL": "your-base-url"
}
```

### Project Structure tree

```

├── README.md
├── agency_banking.iml
├── analysis_options.yaml
├── assets
│   └── icons
│       ├── 3line.jpg
│       └── 3line.png
├── lib
│   ├── core
│   │   ├── app_widget.dart
│   │   ├── core.dart
│   │   ├── core_app_utils
│   │   │   ├── api_results.dart
│   │   │   ├── app_setups.dart
│   │   │   ├── core_local_config.dart
│   │   │   ├── jwt.dart
│   │   │   └── token_interceptor.dart
│   │   ├── core_dto
│   │   │   ├── auth_agent.dart
│   │   │   └── base_response.dart
│   │   ├── data
│   │   │   ├── auth_user_vm.dart
│   │   │   └── cache
│   │   │       ├── cache.dart
│   │   │       ├── secured_st_impl.dart
│   │   │       └── shared_pref_impl.dart
│   │   ├── error
│   │   │   ├── error_handler.dart
│   │   │   ├── exception.dart
│   │   │   └── failure.dart
│   │   ├── managers
│   │   │   ├── base_api_method_vm.dart
│   │   │   ├── endpoints.dart
│   │   │   ├── http_mgr.dart
│   │   │   └── network_mgr.dart
│   │   ├── mixins
│   │   │   ├── form_mixin.dart
│   │   │   └── use_case.dart
│   │   └── repository
│   │       └── base_repo.dart
│   ├── di
│   │   ├── base_di_impl.dart
│   │   ├── ds_di.dart
│   │   ├── repo_di.dart
│   │   ├── use_case_di.dart
│   │   └── vm_di.dart
│   ├── features
│   │   ├── auth
│   │   │   ├── data
│   │   │   │   ├── ds
│   │   │   │   │   ├── auth_local_datasource.dart
│   │   │   │   │   └── auth_remote_datasource.dart
│   │   │   │   └── model
│   │   │   │       ├── password_validate.dart
│   │   │   │       └── user_dto.dart
│   │   │   ├── domain
│   │   │   │   ├── auth_repo.dart
│   │   │   │   └── auth_use_case.dart
│   │   │   └── presentation
│   │   │       ├── screens
│   │   │       │   └── login.dart
│   │   │       └── vm
│   │   │           └── auth_vm.dart
│   │   ├── home
│   │   │   ├── data
│   │   │   │   ├── ds
│   │   │   │   │   └── account_local_ds.dart
│   │   │   │   └── model
│   │   │   │       └── account.dart
│   │   │   ├── domain
│   │   │   │   ├── repo
│   │   │   │   │   └── account_repo.dart
│   │   │   │   └── use_cases
│   │   │   │       └── account_use_case.dart
│   │   │   ├── home.dart
│   │   │   └── presentation
│   │   │       ├── screen
│   │   │       │   └── home_screen.dart
│   │   │       ├── vm
│   │   │       │   └── home_vm.dart
│   │   │       └── widgets
│   │   │           └── account_card.dart
│   │   ├── nav
│   │   │   └── presentation
│   │   │       ├── error
│   │   │       │   └── errors.dart
│   │   │       ├── router
│   │   │       │   └── base_router.dart
│   │   │       ├── routes
│   │   │       │   └── routes.dart
│   │   │       └── screen
│   │   │           ├── bottom_nav.dart
│   │   │           └── tab.dart
│   │   ├── splash
│   │   │   ├── anima.dart
│   │   │   ├── splash.dart
│   │   │   └── vm
│   │   │       └── splash_vm.dart
│   │   └── transfer
│   │       ├── data
│   │       │   ├── transfer_ds.dart
│   │       │   └── transfer_model.dart
│   │       ├── domain
│   │       │   ├── transfer_repo.dart
│   │       │   └── transfer_use_case.dart
│   │       ├── presentation
│   │       │   ├── screen
│   │       │   │   ├── success_screen.dart
│   │       │   │   └── transfer_screen.dart
│   │       │   └── vm
│   │       │       └── transfer_vm.dart
│   │       └── transfer.dart
│   ├── functional_util
│   │   ├── assets.dart
│   │   ├── de_bouncer.dart
│   │   ├── extensions
│   │   │   ├── context_extension.dart
│   │   │   ├── extensions.dart
│   │   │   ├── number.dart
│   │   │   └── string.dart
│   │   ├── functional_utils.dart
│   │   ├── log_util.dart
│   │   └── validators.dart
│   ├── main.dart
│   ├── providers.dart
│   └── ui_widgets
│       ├── animated_entrance.dart
│       ├── app_bar.dart
│       ├── app_button.dart
│       ├── bottom_sheet.dart
│       ├── constants
│       │   ├── constants.dart
│       │   ├── numbers.dart
│       │   └── theme.dart
│       ├── loader
│       │   └── loading.dart
│       ├── search_or_filter
│       │   └── search_input.dart
│       ├── textfields
│       │   └── app_textfield.dart
│       └── ui_widgets.dart
├── pubspec.lock
├── pubspec.yaml

```

## Getting Started

1. Install Flutter and dependencies.
2. Select the desired build flavour.
3. Use VS Code launch configurations.
