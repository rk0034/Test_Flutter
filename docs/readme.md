# profile_showcase

## Personal data (not in git)

1. Copy `env.json.example` to `env.json` in the project root.
2. Edit `env.json`. This file is listed in `.gitignore`.
3. Run:

```bash
flutter run --dart-define-from-file=env.json
```

Keys: `PROFILE_FULL_NAME`, `PROFILE_BIRTH_YEAR`, `PROFILE_BIRTH_MONTH`, `PROFILE_BIRTH_DAY`, `PROFILE_PHONE_DIGITS`, `PROFILE_GENDER`.

`kOwner` is defined in `lib/config/profile_env.dart`. The model lives in `lib/models/profile_owner.dart`.
