import SpriteKit

public extension SKAction {
	
	/// Returns an action that changes both scale factors of a node by the given amount with a damped spring.
	///
	/// The amount is added to the scale factors, it does not multiply them.
	///
	/// - Parameters:
	///   - scale: The amount to add to the horizontal and vertical scale factors.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func scale(
		by scale: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		scaleX(
			by: scale,
			y: scale,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
	/// Returns an action that changes both scale factors of a node to the given value with a damped spring.
	///
	/// ```swift
	/// button.run(.scale(to: 1.2, duration: 0.4, springDamping: 0.3, initialSpringVelocity: 0))
	/// ```
	///
	/// - Parameters:
	///   - scale: The horizontal and vertical scale factor to change to.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func scale(
		to scale: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		scaleX(
			to: scale,
			y: scale,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
	/// Returns an action that changes the scale factors of a node by the given amounts with a damped spring.
	///
	/// The amounts are added to the scale factors, they do not multiply them.
	///
	/// - Parameters:
	///   - xScale: The amount to add to the horizontal scale factor.
	///   - yScale: The amount to add to the vertical scale factor.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func scaleX(
		by xScale: CGFloat,
		y yScale: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		.group([
			animate(
				.xScale,
				by: xScale,
				to: nil,
				duration: duration,
				springDamping: springDamping,
				initialSpringVelocity: initialSpringVelocity
			),
			animate(
				.yScale,
				by: yScale,
				to: nil,
				duration: duration,
				springDamping: springDamping,
				initialSpringVelocity: initialSpringVelocity
			)
		])
	}
	
	/// Returns an action that changes the horizontal scale factor of a node to the given value with a damped spring.
	///
	/// - Parameters:
	///   - scale: The horizontal scale factor to change to.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func scaleX(
		to scale: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.xScale,
			by: nil,
			to: scale,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
	/// Returns an action that changes the vertical scale factor of a node to the given value with a damped spring.
	///
	/// - Parameters:
	///   - scale: The vertical scale factor to change to.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func scaleY(
		to scale: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.yScale,
			by: nil,
			to: scale,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
	/// Returns an action that changes the scale factors of a node to the given values with a damped spring.
	///
	/// - Parameters:
	///   - xScale: The horizontal scale factor to change to.
	///   - yScale: The vertical scale factor to change to.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func scaleX(
		to xScale: CGFloat,
		y yScale: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		.group([
			scaleX(
				to: xScale,
				duration: duration,
				springDamping: springDamping,
				initialSpringVelocity: initialSpringVelocity
			),
			scaleY(
				to: yScale,
				duration: duration,
				springDamping: springDamping,
				initialSpringVelocity: initialSpringVelocity
			)
		])
	}
	
}
