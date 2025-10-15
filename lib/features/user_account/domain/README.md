# User Account Domain

This folder contains the domain layer for the User Accounts & Profiles feature.

Structure:
- entities/: domain entities (e.g., `user.dart`)
- repositories/: repository interfaces (e.g., `user_repository.dart`)
- usecases/: use case classes (e.g., `sign_in.dart`, `sign_up.dart`, `sign_out.dart`, `get_user_by_id.dart`, `get_current_user.dart`, `update_profile.dart`)

Notes:
- Entities extend `Equatable`.
- Repositories and usecases use `dartz.Either<Failure, T>` in signatures.
- Failures are defined in `lib/core/error/failure.dart`.

If you need to regenerate or extend domain contracts, follow Clean Architecture conventions and keep domain pure (no Firebase or platform imports).
