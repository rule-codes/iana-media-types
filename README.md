# iana-media-types

An independent implementation of IANA Media Types. Not affiliated with, endorsed by or certified by IANA.

The file extensions IANA's media type registrations name, and the RFC 9110 media type each stands for.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/iana-media-types", branch: "main")`
- `.product(name: "IANA Media Types", package: "iana-media-types")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IANA Media Types` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IANA_Media_Types

- `IANA.MediaTypes` (enum)
- `IANA.MediaTypes.Extension` (struct)
