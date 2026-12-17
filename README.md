[![Tests](https://github.com/apakabarlabs/serbian-translit-swift/actions/workflows/tests.yml/badge.svg)](https://github.com/apakabarlabs/serbian-translit-swift/actions/workflows/tests.yml)
[![Documentation](https://github.com/apakabarlabs/serbian-translit-swift/actions/workflows/documentation.yml/badge.svg)](https://apakabarlabs.github.io/serbian-translit-swift/documentation/serbiantranslit/)

# serbian-translit-swift

Deterministic Serbian and Montenegrin script conversion, Cyrillic ↔ Latin.
Word-level case handling, digraph handling, quoted-region protection,
Roman-numeral and non-native-word filtering.

Swift port of [serbian-translit-python](https://github.com/apakabarlabs/serbian-translit-python).
Both share the same YAML rule table and test corpus, so behaviour is
identical across languages.

## Installation

Swift Package Manager. Add to `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/apakabarlabs/serbian-translit-swift", from: "0.4.2")
]
```

Then depend on the `SerbianTranslit` product from your target.

## Usage

```swift
import SerbianTranslit

SRP.toCyr("Njujork")
SRP.toCyr("LJUBAV")
SRP.toCyr("New York")
SRP.toCyr("grupa „AC/DC\"")
SRP.toLat("Њујорк")

CNR.toCyr("śever")
CNR.toLat("с́евер")
```

## Speech comparison (0.5.0 and later)

Use `SRP.toLatForSpeech("Каже „Ћао!”")` to get `Kaže „Ćao!”` for comparison
with a Latin-script transcript. This converts Serbian Cyrillic throughout
the text, including links, email addresses, hashtags, mentions and mixed-case
words. Keep the original for display and for opening links.

## Standard conversion

- **Digraphs** `lj`, `nj`, `dž` (Latin) ↔ `љ`, `њ`, `џ` (Cyrillic) with
  case preservation (`Nj` in title-case position, `NJ` inside all-caps).
- **Montenegrin extras** `ś`, `ź` ↔ `с́`, `з́` (base letter + combining
  acute U+0301; no precomposed codepoints exist).
- **Đ variants** `Đ` (U+0110), `đ` (U+0111), `Ð` (U+00D0), `ð` (U+00F0)
  all map to `Ђ`/`ђ`.
- **Roman-numeral-shaped tokens** stay Latin when they are canonical uppercase forms
  of at least two characters. In Latin-to-Cyrillic conversion, `MI`, `LI`, `VI`, and
  `CI` are treated as Serbian words instead.
- **Words with non-native letters** (Latin `w`, `x`, `y`, `q`) are skipped
  whole; treated as foreign inclusions.
- **Quoted regions** (`"…"`, `„…"`, `„…”`, `„…“`, `“…”`, `«…»`) are not transliterated,
  though their Unicode representation is still normalised to NFC with the full input.
- **Mixed-case words** longer than two characters (`iPhone`, `YouTube`, `mRNA`)
  are not transliterated.
- **`dj` remains two letters** because it is not interpreted as the single letter `đ`.
- **Links with a scheme and `://`**, lowercase `www.` links, emails, hashtags,
  and @-mentions are protected before word-splitting.
- **NFD input** is normalised to NFC first, so text from the iOS clipboard
  transliterates correctly.

## Requirements

- Swift 6.0
- iOS 15+, macOS 12+

## Documentation

The [Swift-DocC API reference](https://apakabarlabs.github.io/serbian-translit-swift/documentation/serbiantranslit/)
is generated from the public API on every push to `main`.

## Lines of Code

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/apakabarlabs/serbian-translit-swift/main/.github/loc-history-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/apakabarlabs/serbian-translit-swift/main/.github/loc-history-light.svg">
  <img src="https://raw.githubusercontent.com/apakabarlabs/serbian-translit-swift/main/.github/loc-history.svg" alt="Lines of code over time">
</picture>
