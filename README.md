# w3c-soap

An independent implementation of W3C SOAP. Not affiliated with, endorsed by or certified by the W3C.

Use this package when you write or read SOAP 1.1 and 1.2 messages: the envelope with its header and body, and a fault as a typed value.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/w3c-soap", branch: "main")`
- `.product(name: "W3C SOAP", package: "w3c-soap")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

Module `XML` here has the same name as the one of apple/swift-mmio, and no alias is known to build both into one app.

## Products

- `W3C SOAP` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### W3C_SOAP

- `W3C.SOAP` (enum)
- `W3C.SOAP.Edition` (enum)
- `W3C.SOAP.Fault` (struct)

## Left out

The edition: Simple Object Access Protocol (SOAP) 1.1, W3C Note of 8 May 2000, and SOAP Version 1.2 Part 1: Messaging Framework, second edition, W3C Recommendation of 27 April 2007. An envelope states its own edition by its namespace, so one type reads both, with the edition as a value.

- The encoding of SOAP 1.1 section 5 and of SOAP 1.2 Part 2.
- `mustUnderstand`, `actor` and `role` on a header block.
- Of a fault with its reason in several languages, the first is read.
