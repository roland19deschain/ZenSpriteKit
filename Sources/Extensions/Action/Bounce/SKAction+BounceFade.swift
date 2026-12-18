import SpriteKit

public extension SKAction {
	
	/// Returns an action that changes the alpha value of a node to `1` with a damped spring.
	///
	/// ```swift
	/// node.run(.fadeIn(withDuration: 0.5, springDamping: 0.6, initialSpringVelocity: 0))
	/// ```
	///
	/// - Parameters:
	///   - withDuration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func fadeIn(
		withDuration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.alpha,
			by: nil,
			to: 1,
			duration: withDuration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
	/// Returns an action that changes the alpha value of a node to `0` with a damped spring.
	///
	/// - Parameters:
	///   - withDuration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func fadeOut(
		withDuration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.alpha,
			by: nil,
			to: 0,
			duration: withDuration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
	/// Returns an action that changes the alpha value of a node by the given amount with a damped spring.
	///
	/// - Parameters:
	///   - factor: The amount to change the alpha value by.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func fadeAlpha(
		by factor: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.alpha,
			by: factor,
			to: nil,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
	/// Returns an action that changes the alpha value of a node to the given value with a damped spring.
	///
	/// - Parameters:
	///   - factor: The alpha value to change to.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func fadeAlpha(
		to factor: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.alpha,
			by: nil,
			to: factor,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
}
