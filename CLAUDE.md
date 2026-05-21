# Money Interest — Project Rules for Claude

This file governs how Claude should write, structure, and reason about code in this project.
Read this before touching any file.

---

## Architecture

This project follows **Clean Architecture** with **Feature-First** organization, identical to `fin-ai-app` and `sl_frontend`.

```
lib/
├── config/              # Environment config (--dart-define)
├── core/                # Shared infrastructure — never import features here
│   ├── bloc/            # AppBlocObserver only
│   ├── common/          # BaseApiRepository, AppBar utils, toast utils
│   ├── constants/       # api_constants.dart, shared_pref.dart
│   ├── error/           # AppException + Failure hierarchies
│   ├── firebase/        # FirebaseAuthService
│   ├── network/         # DioClient, NetworkInfo, interceptors
│   ├── router/          # GoRouter, AppRoutes, AuthGuard
│   ├── theme/           # AppTheme, AppColors, AppDimensions, AppTextStyles
│   ├── utils/           # logger.dart, data_state.dart, extensions, safepop
│   └── widgets/         # Truly reusable widgets (no feature-specific logic)
├── data/
│   ├── datasource/remote/   # Retrofit @RestApi services
│   └── repositories/        # Repository implementations (…Imp)
├── domain/
│   ├── model/{request,response,enums}/
│   └── repositories/        # Abstract interfaces
├── features/
│   └── feature_name/
│       └── presentation/
│           ├── bloc/         # event, state, bloc
│           ├── pages/        # full screens
│           └── widgets/      # feature-specific widgets
├── locator.dart
└── main.dart
```

### Layer rules
- **Domain** is pure Dart — no Flutter, no Dio, no get_it imports.
- **Data** implements domain interfaces. Never import presentation from data.
- **Presentation** consumes domain repositories via BLoC. Never call Retrofit services directly from a BLoC.
- **Core** is shared infrastructure. Features must not bleed into core.

---

## Widget Rules

### Always use `HookWidget` — never `StatefulWidget`

Every widget that needs local state, controllers, or lifecycle must extend `HookWidget`.
Never create a `StatefulWidget`. Use `flutter_hooks` instead.

```dart
// CORRECT
class MyFormPage extends HookWidget {
  const MyFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController();
    final focusNode = useFocusNode();
    final isVisible = useState(false);
    final animController = useAnimationController(duration: const Duration(milliseconds: 300));

    return Scaffold(...);
  }
}

// WRONG — never do this
class MyFormPage extends StatefulWidget { ... }
class _MyFormPageState extends State<MyFormPage> { ... }
```

### Common hooks to use
| Need | Hook |
|------|------|
| Text input | `useTextEditingController()` |
| Focus | `useFocusNode()` |
| Local bool/value | `useState<T>()` |
| Animation | `useAnimationController()` |
| Memoized value | `useMemoized(() => ...)` |
| Side effect | `useEffect(() { ... }, [dep])` |
| ScrollController | `useScrollController()` |

### Stateless widgets
Use `StatelessWidget` for purely presentational widgets that take only props — no hooks needed.

```dart
class PriceTag extends StatelessWidget {
  const PriceTag({required this.amount, super.key});
  final double amount;
  ...
}
```

---

## Navigation — Safe Pop

**Never call `context.pop()` directly.** Always use `safePop()` from `core/utils/services/safepop.dart`.

```dart
// CORRECT
safePop(context);

// WRONG — crashes if nothing to pop
context.pop();
```

**Always check `context.mounted` before any navigation or UI call after an `await`.**

```dart
// CORRECT
await someAsyncCall();
if (!context.mounted) return;
context.go(AppRoutes.home);

// WRONG
await someAsyncCall();
context.go(AppRoutes.home); // context may be stale
```

**Use `context.go()` for replacing the stack, `context.push()` for pushing on top.**

---

## State Management — BLoC

- Every feature gets its own `bloc/` folder with three files: `_event.dart`, `_state.dart`, `_bloc.dart`.
- States use `copyWith` for immutable updates.
- States use an enum for status (`initial`, `loading`, `success`, `error`).
- Events extend `Equatable`.
- States extend `Equatable`.

```dart
// State template
class FeatureState extends Equatable {
  const FeatureState({
    this.status = FeatureStatus.initial,
    this.errorMessage,
    this.data,
  });

  final FeatureStatus status;
  final String? errorMessage;
  final SomeModel? data;

  FeatureState copyWith({...}) => FeatureState(...);

  @override
  List<Object?> get props => [status, errorMessage, data];
}
```

- Use `BlocListener` for one-time side effects (navigation, toasts).
- Use `BlocBuilder` for UI that rebuilds on state.
- Use `BlocConsumer` only when you need both in one widget.

---

## Dependency Injection — GetIt

All registrations live in `locator.dart` only. The order matters:

1. SharedPreferences
2. Dio (with interceptors)
3. Firebase + Google Sign-In
4. Connectivity + NetworkInfo + DioClient
5. FirebaseAuthService
6. Retrofit Services
7. Repositories

**Never instantiate services or repositories inside a BLoC or widget.** Always pull from `locator<T>()`.

When adding a new feature:
1. Create the Retrofit service in `data/datasource/remote/`
2. Create the abstract repo in `domain/repositories/`
3. Create the implementation in `data/repositories/`
4. Register service → then repo in `locator.dart`
5. Add the BLoC provider in `main.dart` `MultiBlocProvider`

---

## Network & API

- All HTTP calls go through Retrofit `@RestApi` services — no raw `Dio` in blocs or repositories.
- All repository methods return `DataState<T>` via `getStateOf<T>()` from `BaseApiRepository`.
- Add new endpoints to `core/constants/api/api_constants.dart` — never hardcode URLs.

```dart
// CORRECT
Future<DataState<UserResponseModel>> getMe() =>
    getStateOf(request: () => _userService.getMe());

// WRONG
final response = await dio.get('/api/v1/auth/me');
```

---

## Models & Code Generation

- Request models → `domain/model/request/`
- Response models → `domain/model/response/`
- Enums → `domain/model/enums/`
- All models use `@JsonSerializable()` with `part 'filename.g.dart'`
- After adding or editing a model, always run:

```bash
dart run build_runner build
```

---

## Theme — Never Hardcode Values

| Need | Use |
|------|-----|
| Colors | `BrandGold`, `CoralRed`, `AppColors` from `core/theme/colors/` |
| Spacing/radius/sizes | `AppDimensions` from `core/theme/dimensions/` |
| Text styles | `AppTextStyles` from `core/theme/text_styles/` |
| Theme colors | `Theme.of(context).colorScheme.*` |

```dart
// CORRECT
padding: const EdgeInsets.all(AppDimensions.paddingM),
style: AppTextStyles.bodyMedium.copyWith(color: AppColors.k700),

// WRONG
padding: const EdgeInsets.all(16),
style: const TextStyle(fontSize: 14, color: Color(0xFFB5B5B5)),
```

---

## Logging — Use AppLogger

Never use `print()` or `debugPrint()` directly in features or repositories.

```dart
// CORRECT
AppLogger.info('User signed in: $email');
AppLogger.error('Failed to load data', error, stackTrace);
AppLogger.warning('Token missing from storage');

// WRONG
print('user signed in');
debugPrint('error: $e');
```

---

## Error Handling

- In BLoCs, always catch errors and emit an error state with `errorMessage`.
- Never let exceptions bubble up to the UI uncaught.
- In repositories, all errors are wrapped in `DataFailed` by `BaseApiRepository` — no extra try/catch needed there.

```dart
// In a BLoC handler
try {
  emit(state.copyWith(status: FeatureStatus.loading));
  final result = await _repository.doSomething();
  if (result is DataSuccess) {
    emit(state.copyWith(status: FeatureStatus.success, data: result.data));
  } else {
    emit(state.copyWith(
      status: FeatureStatus.error,
      errorMessage: (result as DataFailed).errorMessage,
    ));
  }
} catch (e) {
  AppLogger.error('Feature error', e);
  emit(state.copyWith(status: FeatureStatus.error, errorMessage: e.toString()));
}
```

---

## File & Code Size Limits

- Max **400 lines** per file. Split if it grows beyond this.
- Max **50 lines** per method/function. Extract if longer.
- No deep nesting — use early returns.
- No magic numbers — use `AppDimensions` or named constants.

---

## Adding a New Feature — Checklist

When the user asks to add a new feature (e.g. "add loans screen"):

1. `domain/model/response/loan_response_model.dart` — add response model
2. `domain/model/request/create_loan_request.dart` — add request model if needed
3. `core/constants/api/api_constants.dart` — add endpoint constants
4. `data/datasource/remote/loan_service.dart` — add Retrofit service
5. `domain/repositories/loan_repository.dart` — add abstract interface
6. `data/repositories/loan_repository_imp.dart` — add implementation
7. `locator.dart` — register service, then repository
8. `features/loans/presentation/bloc/loan_event.dart` — events
9. `features/loans/presentation/bloc/loan_state.dart` — state + status enum
10. `features/loans/presentation/bloc/loan_bloc.dart` — bloc
11. `features/loans/presentation/pages/loans_page.dart` — HookWidget page
12. `core/router/app_routes.dart` — add route constant
13. `core/router/app_router.dart` — add GoRoute
14. `main.dart` — add BlocProvider
15. Run `dart run build_runner build`

---

## What NOT to Do

- Do NOT use `StatefulWidget` — use `HookWidget`.
- Do NOT call `context.pop()` — use `safePop(context)`.
- Do NOT use `Navigator.of(context).push()` — use GoRouter (`context.go` / `context.push`).
- Do NOT hardcode colors, sizes, or strings in widgets.
- Do NOT import `dio` directly in BLoCs or widgets.
- Do NOT put business logic in pages — it belongs in BLoCs.
- Do NOT create new abstractions speculatively — only when actually needed.
- Do NOT add comments to self-evident code.
- Do NOT use `print()` — use `AppLogger`.
- Do NOT skip `dart run build_runner build` after editing models.
- Do NOT register dependencies outside `locator.dart`.
