# ZenSpriteKit

[![Swift 6.4](https://img.shields.io/badge/Swift-6.4-orange.svg)](https://swift.org)
[![Platforms](https://img.shields.io/badge/platforms-iOS%20%7C%20tvOS%20%7C%20macOS%20%7C%20watchOS-lightgrey.svg)](https://swift.org)
[![Swift Package Manager](https://img.shields.io/badge/SPM-compatible-brightgreen.svg)](https://swift.org/package-manager/)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

ZenSpriteKit is a collection of convenient and concise extensions for the SpriteKit framework: spring versions
of the standard animations, color and texture actions, action shortcuts and helpers for nodes, emitters and textures.

## Requirements

- **iOS** 26.0+ / **tvOS** 26.0+ / **watchOS** 26.0+ / **macOS** 26.0+
- Xcode with Swift 6.4+
- Depends on [ZenSwift](https://github.com/roland19deschain/ZenSwift) (resolved automatically by SPM)

## Installation

ZenSpriteKit is distributed via [Swift Package Manager](https://swift.org/package-manager/):

```swift
dependencies: [
	.package(url: "https://github.com/roland19deschain/ZenSpriteKit.git", from: "3.0.0")
]
```

## Usage

### Spring actions

Every standard animation has a spring version with a damped oscillation, like `UIView` spring animations:

```swift
node.run(.move(by: CGVector(dx: 0, dy: 100), duration: 0.8, springDamping: 0.4, initialSpringVelocity: 0))
node.run(.scale(to: 1.2, duration: 0.4, springDamping: 0.3, initialSpringVelocity: 0))
node.run(.fadeIn(withDuration: 0.5, springDamping: 0.6, initialSpringVelocity: 0))
sprite.run(.resize(toWidth: 120, height: 80, duration: 0.5, springDamping: 0.5, initialSpringVelocity: 0))
```

Available for position (`move`, `moveBy`, `moveTo`), alpha (`fadeIn`, `fadeOut`, `fadeAlpha`), rotation, scale,
size and color blend factor of sprites, and speed. Any `CGFloat` property can be animated with
`SKAction.animate(keyPath:by:...)` / `animate(keyPath:to:...)`.

`springDamping` is the damping ratio: values close to `0` oscillate more, `1` settles without oscillation.
`initialSpringVelocity` is relative to the animated distance: `1` is the whole distance per second.

### Action shortcuts

```swift
let pulse = SKAction.scale(to: 1.1, duration: 0.2).easeInEaseOut.pulse // the action and its reverse
spinner.run(.rotateInfinite(turnover: 1, isClockwise: true))
explosion.run(.removeFromParentAfterDelay(2))
node.run([.fadeIn(withDuration: 0.3), .scale(to: 1, duration: 0.3)].group)
node.tryRun(pulse.infinite, withKey: "pulse") // does not restart a running action
```

### Colors and textures

```swift
shape.run(.colorizeShape(from: .red, to: .blue, duration: 0.3))
label.run(.colorizeLabel(from: .white, to: .yellow, duration: 0.3))
sprite.run(.infiniteAnimate("Run".textureAtlas.textures, timePerFrame: 1 / 12))
```

### Nodes and emitters

```swift
scene.recursivelyEnumerateChildren { node, stop in
	if node.name == "player" {
		stop.pointee = true
	}
}

if let explosion = "Explosion".emitter {
	explosion.fillParticles(with: .orange)
	node.place(splash: explosion, target: scene) // removed when all particles disappear
}
```

SpriteKit nodes are isolated to the main actor, so the helpers of nodes, emitters (`String.emitter`) and the
key path based `animate` actions are main-actor isolated; the other action factories can be called anywhere.
Every public declaration is documented: use Quick Help in Xcode (⌥-click) for details and examples.

## License

ZenSpriteKit is released under an MIT license. See [LICENSE](LICENSE) for more information.
