# AGENTS.md

Guidance for AI coding agents working in this repository.

## Project overview

ZenSpriteKit is a library of SpriteKit extensions: spring (damped oscillation) versions of the standard
`SKAction` animations, color and texture actions, action shortcuts (`pulse`, `infinite`, timing modes),
and helpers for nodes, emitters, textures and texture atlases.

- Distribution: **Swift Package Manager only** (CocoaPods support was dropped — do not add a podspec).
- Swift tools version: **6.4**, language mode: **Swift 6** (strict concurrency checking is on).
- Platforms: iOS 26+, tvOS 26+, macOS 26+, watchOS 26+.
- Product: a single **static** library `ZenSpriteKit`.
- Dependency: [ZenSwift](https://github.com/roland19deschain/ZenSwift) (`[safe:]`, `radians`).

## Layout

```
Package.swift
Sources/
  Extensions/
    Action/             SKAction shortcuts, color and texture actions, [SKAction].group / .sequence
                        internal customMainActorAction (custom actions with a main-actor block)
      Bounce/           spring actions: SKAction+Bounce<Property>.swift,
                        internal SpringAnimatedProperty (node property accessors) and SpringCurve (spring math)
    Emitter/            SKEmitterNode helpers, String.emitter
    Node/               SKNode helpers
    Range/              SKRange.zero
    Texture/, TextureAtlas/   SKTexture / SKTextureAtlas helpers, String.texture / .textureAtlas
  Color/                internal RGBAColor (sRGB components of any SKColor, interpolation)
  Functions/            internal lerp(from:to:fraction:)
Tests/                  XCTest target; SceneRunner runs actions without a view through SKRenderer
```

## Build & test

```bash
swift build
swift test
# every platform must compile, not only macOS:
xcodebuild -scheme ZenSpriteKit -destination 'generic/platform=iOS' build
xcodebuild -scheme ZenSpriteKit -destination 'generic/platform=tvOS' build
xcodebuild -scheme ZenSpriteKit -destination 'generic/platform=watchOS' build
```

After code changes, build and run the tests to verify them; the build must stay free of warnings.
Tests of actions use `SceneRunner`: start the scene clock at a non-zero time, and run actions that change
the `speed` of a node with `advanceInRealTime(by:)` — SpriteKit rebases the actions of a node on the real time
when its speed changes.

## Conventions

### Files and naming
- One feature per file, named `<ExtendedType>+<Feature>.swift`, placed in a folder named after the type.
- Files import `SpriteKit` (and `ZenSwift` when needed); use `SKColor`, not `UIColor` / `NSColor`,
  so the code compiles on every platform.
- Read color components with `RGBAColor`, never with `getRed`: it raises an exception on macOS
  for catalog colors and fails on iOS for colors outside the RGB color spaces.

### Code style
- Indent with **tabs**.
- Blank lines keep the Xcode indentation: inside `{ ... }` a blank line consists of as many tabs as there are
  enclosing braces (one inside a type or an extension, two inside its method). Blank lines at the top level stay empty.
  Never strip this whitespace.
- Annotate the type of a local constant or variable when the compiler has to infer it from a non-trivial
  expression: arithmetic, `??`, ternary operators, collection literals, chains of closures, overloaded math functions.
  Do not annotate when the type is obvious: initializer calls, properties and methods with a known result type,
  casts and optional bindings of them.
- Avoid `static` stored properties and helper methods: keep constants and logic in instance properties and methods,
  or in a separate helper type whose instance does the work (`SpringCurve(...).value(at:)`). Static convenience
  constructors (`SKAction.empty`, `SKRange.zero`, `SpringAnimatedProperty.alpha`) are fine; the factory methods
  of `SKAction` are static because SpriteKit's own API is.
- Public extensions are declared as `public extension Type { ... }` with a blank line
  after the opening brace and before the closing brace.
- Long calls are split one argument per line (see existing files).
- Group declarations with `// MARK: - <Section>` comments.

### Public API
- The library is consumed by other projects: **do not rename, remove or change signatures/behaviour
  of public declarations** unless explicitly requested. Additive changes are fine; to fix a name,
  add the new declaration and deprecate the old one with `@available(*, deprecated, renamed:)`.
- Value types conform to `Sendable` and `Equatable` whenever possible.

### Concurrency (Swift 6)
- SpriteKit nodes are isolated to the main actor (except on watchOS), `SKAction` is not: action factories stay
  nonisolated. Custom actions are created with the internal `SKAction.customMainActorAction(withDuration:actionBlock:)`,
  whose block runs on the main actor (SpriteKit calls custom action blocks on the main thread).
- Key paths to node properties can be formed only on the main actor and are not `Sendable`: internal code
  accesses node properties through `SpringAnimatedProperty` closures; APIs that take a key path are `@MainActor`.
- A custom action must not keep per-run state in variables captured by its block: the same action can run
  several times and on several nodes at once.

### Documentation
Every declaration has a `///` doc comment (no `/** */` blocks) in the following order:

````swift
/// One-sentence summary of what the declaration returns or does.
///
/// Optional discussion: units (seconds, radians), which nodes the action applies to, edge cases.
///
/// ```swift
/// node.run(.fadeIn(withDuration: 0.5, springDamping: 0.6, initialSpringVelocity: 0))
/// ```
///
/// - Parameters:
///   - withDuration: The duration of the animation, in seconds.
///   - springDamping: The damping ratio of the spring.
/// - Returns: An action to run on a node.
````

- Use `- Parameter name:` for a single parameter and `- Parameters:` with an indented list for several.
- Use `- Returns:`, `- Important:` (side effects), `- Warning:` (crashes, undocumented behaviour).
- Code examples use fenced ```` ```swift ```` blocks; the results in examples must be correct (cover them with tests).
- Refer to code with backticks (`nil`, `true`, `SKNode`), write "a Boolean value" for `Bool` results.
- Members that implement protocol requirements inherit their documentation.

## Repository rules
- Do not commit, push, tag or create branches unless the maintainer explicitly asks; leave changes in the working tree for review.
- Releases: commits go to `develop`, `master` is fast-forwarded to `develop`, the release is a lightweight
  tag in the `MAJOR.MINOR.PATCH` format (e.g. `3.0.0`) pushed together with both branches.
- `LICENSE` intentionally has no year in the copyright line.
