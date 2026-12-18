import SpriteKit

/// A property of a node that a spring animation reads and writes.
///
/// Nodes are isolated to the main actor, so the property is accessed on the main actor,
/// while the actions that animate it can be created anywhere.
struct SpringAnimatedProperty: Sendable {
	
	// MARK: - Stored Properties
	
	/// Returns the current value of the property, or `nil` if the node does not have the property.
	let value: @MainActor @Sendable (SKNode) -> CGFloat?
	/// Sets the value of the property, if the node has the property.
	let setValue: @MainActor @Sendable (SKNode, CGFloat) -> Void
	
	// MARK: - Life Cycle
	
	/// Creates a property from the closures that read and write it.
	init(
		value: @escaping @MainActor @Sendable (SKNode) -> CGFloat?,
		setValue: @escaping @MainActor @Sendable (SKNode, CGFloat) -> Void
	) {
		self.value = value
		self.setValue = setValue
	}
	
	/// Creates a property of the nodes of type `T` at the given key path.
	///
	/// Key paths to the properties of nodes are formed on the main actor and are not `Sendable`,
	/// so the property is created on the main actor too.
	@MainActor init<T>(keyPath: ReferenceWritableKeyPath<T, CGFloat>) {
		self.init(
			value: { node in
				(node as? T)?[keyPath: keyPath]
			},
			setValue: { node, value in
				guard let target = node as? T else {
					return
				}
				target[keyPath: keyPath] = value
			}
		)
	}
	
}

// MARK: - Node Properties

extension SpringAnimatedProperty {
	
	/// The alpha value of a node.
	static var alpha: Self {
		Self(value: { $0.alpha }, setValue: { $0.alpha = $1 })
	}
	
	/// The x-coordinate of the position of a node.
	static var positionX: Self {
		Self(value: { $0.position.x }, setValue: { $0.position.x = $1 })
	}
	
	/// The y-coordinate of the position of a node.
	static var positionY: Self {
		Self(value: { $0.position.y }, setValue: { $0.position.y = $1 })
	}
	
	/// The rotation of a node around the z-axis, in radians.
	static var zRotation: Self {
		Self(value: { $0.zRotation }, setValue: { $0.zRotation = $1 })
	}
	
	/// The horizontal scale factor of a node.
	static var xScale: Self {
		Self(value: { $0.xScale }, setValue: { $0.xScale = $1 })
	}
	
	/// The vertical scale factor of a node.
	static var yScale: Self {
		Self(value: { $0.yScale }, setValue: { $0.yScale = $1 })
	}
	
	/// The speed of the actions of a node.
	static var speed: Self {
		Self(value: { $0.speed }, setValue: { $0.speed = $1 })
	}
	
	/// The width of a sprite node.
	static var spriteWidth: Self {
		Self(
			value: { ($0 as? SKSpriteNode)?.size.width },
			setValue: { node, value in
				(node as? SKSpriteNode)?.size.width = value
			}
		)
	}
	
	/// The height of a sprite node.
	static var spriteHeight: Self {
		Self(
			value: { ($0 as? SKSpriteNode)?.size.height },
			setValue: { node, value in
				(node as? SKSpriteNode)?.size.height = value
			}
		)
	}
	
	/// The color blend factor of a sprite node.
	static var colorBlendFactor: Self {
		Self(
			value: { ($0 as? SKSpriteNode)?.colorBlendFactor },
			setValue: { node, value in
				(node as? SKSpriteNode)?.colorBlendFactor = value
			}
		)
	}
	
}
