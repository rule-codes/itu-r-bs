# itu-r-bs

Use this package when you write a Swift package for one of the ITU-R Recommendations of series BS (broadcasting service, sound) and need the shared `ITU.R.BS` namespace to put it in. The `ITU-R BS` product declares one empty enum, `ITU.R.BS`, nested in the `ITU.R` namespace of the itu-r package. Each document's package extends it with that document's number, as itu-r-bs-1770 does, so code from different packages meets under one name.

## Laws

- `ITU.R.BS` is an enum with no cases and no members. It cannot be made into a value; it only names a place for other packages' types.
- Importing `ITU-R BS` also imports `ITU-R`, which it re-exports.
