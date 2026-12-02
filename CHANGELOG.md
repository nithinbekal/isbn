# Changelog

## v0.2.0

### Added

- Add `ISBN.convert_13_to_10/1` for ISBN-13 codes with a `978` prefix.

  ```elixir
  ISBN.convert_13_to_10("9781617292019")
  #=> "161729201X"
  ```

### Changed

- Require Elixir 1.16 or later.

### Fixed

- Fix ISBN-13 validation and conversion when the check digit is `0`.
- Accept lowercase `x` as the ISBN-10 check digit.

## v0.1.2 (2016-11-23)

### Removed

- Remove function `remove_dashes/1` that was accidentally made public

## v0.1.1 (2016-11-23)

### Added

- Add `ISBN.convert_10_to_13/1` function
- Add `ISBN.valid_isbn10?/1` and `ISBN.valid_isbn13?/1` functions
