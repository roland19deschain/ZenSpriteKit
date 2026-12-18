import SpriteKit

public extension SKAction {
	
	/// Returns an action that moves a node by the given vector with a damped spring.
	///
	/// ```swift
	/// node.run(
	/// 	.move(
	/// 		by: CGVector(dx: 0, dy: 100),
	/// 		duration: 0.8,
	/// 		springDamping: 0.4,
	/// 		initialSpringVelocity: 0
	/// 	)
	/// )
	/// ```
	///
	/// - Parameters:
	///   - delta: The vector to move the node by.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func move(
		by delta: CGVector,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		moveBy(
			x: delta.dx,
			y: delta.dy,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
	/// Returns an action that moves a node to the given position with a damped spring.
	///
	/// - Parameters:
	///   - location: The position to move the node to, in the coordinate system of its parent.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func move(
		to location: CGPoint,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		.group([
			moveTo(
				x: location.x,
				duration: duration,
				springDamping: springDamping,
				initialSpringVelocity: initialSpringVelocity
			),
			moveTo(
				y: location.y,
				duration: duration,
				springDamping: springDamping,
				initialSpringVelocity: initialSpringVelocity
			)
		])
	}
	
	/// Returns an action that moves a node by the given distances with a damped spring.
	///
	/// - Parameters:
	///   - deltaX: The distance to move the node along the x-axis.
	///   - deltaY: The distance to move the node along the y-axis.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func moveBy(
		x deltaX: CGFloat,
		y deltaY: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		.group([
			animate(
				.positionX,
				by: deltaX,
				to: nil,
				duration: duration,
				springDamping: springDamping,
				initialSpringVelocity: initialSpringVelocity
			),
			animate(
				.positionY,
				by: deltaY,
				to: nil,
				duration: duration,
				springDamping: springDamping,
				initialSpringVelocity: initialSpringVelocity
			)
		])
	}
	
	/// Returns an action that moves a node horizontally to the given x-coordinate with a damped spring.
	///
	/// - Parameters:
	///   - x: The x-coordinate to move the node to.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func moveTo(
		x: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.positionX,
			by: nil,
			to: x,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
	/// Returns an action that moves a node vertically to the given y-coordinate with a damped spring.
	///
	/// - Parameters:
	///   - y: The y-coordinate to move the node to.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on a node.
	static func moveTo(
		y: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.positionY,
			by: nil,
			to: y,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
}
