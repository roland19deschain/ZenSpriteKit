import SpriteKit

public extension SKAction {
	
	/// Returns an action that rotates a node by the given angle with a damped spring.
	///
	/// - Parameters:
	///   - radians: The angle to rotate the node by, in radians; positive values rotate counterclockwise.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func rotate(
		byAngle radians: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.zRotation,
			by: radians,
			to: nil,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
	/// Returns an action that rotates a node to the given angle with a damped spring.
	///
	/// - Parameters:
	///   - radians: The angle to rotate the node to, in radians.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func rotate(
		toAngle radians: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.zRotation,
			by: nil,
			to: radians,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
}
