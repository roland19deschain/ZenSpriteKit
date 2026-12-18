import SpriteKit

public extension SKAction {
	
	/// Returns an action that changes the speed of the actions of a node by the given amount with a damped spring.
	///
	/// - Parameters:
	///   - speed: The amount to change the speed by.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func speed(
		by speed: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.speed,
			by: speed,
			to: nil,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
	/// Returns an action that changes the speed of the actions of a node to the given value with a damped spring.
	///
	/// - Parameters:
	///   - speed: The speed to change to.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func speed(
		to speed: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.speed,
			by: nil,
			to: speed,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
}
