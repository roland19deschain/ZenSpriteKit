import SpriteKit

public extension SKAction {
	
	/// Returns an action that changes a property of a node by the given amount with a damped spring.
	///
	/// The method is isolated to the main actor, where key paths to the properties of nodes are formed.
	///
	/// ```swift
	/// node.run(
	/// 	.animate(
	/// 		keyPath: \SKNode.zPosition,
	/// 		by: 10,
	/// 		duration: 0.6,
	/// 		springDamping: 0.5,
	/// 		initialSpringVelocity: 0
	/// 	)
	/// )
	/// ```
	///
	/// - Parameters:
	///   - keyPath: The key path of the property of the node, which must be of type `T`.
	///   - by: The amount to change the property by.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node of type `T`.
	@MainActor static func animate<T>(
		keyPath: ReferenceWritableKeyPath<T, CGFloat>,
		by: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			SpringAnimatedProperty(keyPath: keyPath),
			by: by,
			to: nil,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
	/// Returns an action that changes a property of a node to the given value with a damped spring.
	///
	/// The method is isolated to the main actor, where key paths to the properties of nodes are formed.
	///
	/// - Parameters:
	///   - keyPath: The key path of the property of the node, which must be of type `T`.
	///   - to: The value to change the property to.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node of type `T`.
	@MainActor static func animate<T>(
		keyPath: ReferenceWritableKeyPath<T, CGFloat>,
		to: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			SpringAnimatedProperty(keyPath: keyPath),
			by: nil,
			to: to,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
}
