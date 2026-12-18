import SpriteKit

public extension SKAction {
	
	/// Returns an action that changes the width of a sprite node to the given value with a damped spring.
	///
	/// - Parameters:
	///   - toWidth: The width to change to.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on an `SKSpriteNode`.
	static func resize(
		toWidth: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.spriteWidth,
			by: nil,
			to: toWidth,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
	/// Returns an action that changes the height of a sprite node to the given value with a damped spring.
	///
	/// - Parameters:
	///   - toHeight: The height to change to.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on an `SKSpriteNode`.
	static func resize(
		toHeight: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.spriteHeight,
			by: nil,
			to: toHeight,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
	/// Returns an action that changes the width of a sprite node by the given amount with a damped spring.
	///
	/// - Parameters:
	///   - byWidth: The amount to change the width by.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on an `SKSpriteNode`.
	static func resize(
		byWidth: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.spriteWidth,
			by: byWidth,
			to: nil,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
	/// Returns an action that changes the height of a sprite node by the given amount with a damped spring.
	///
	/// - Parameters:
	///   - byHeight: The amount to change the height by.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on an `SKSpriteNode`.
	static func resize(
		byHeight: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.spriteHeight,
			by: byHeight,
			to: nil,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
	/// Returns an action that changes the size of a sprite node by the given amounts with a damped spring.
	///
	/// - Parameters:
	///   - width: The amount to change the width by.
	///   - height: The amount to change the height by.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on an `SKSpriteNode`.
	static func resize(
		byWidth width: CGFloat,
		height: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		.group([
			resize(
				byWidth: width,
				duration: duration,
				springDamping: springDamping,
				initialSpringVelocity: initialSpringVelocity
			),
			resize(
				byHeight: height,
				duration: duration,
				springDamping: springDamping,
				initialSpringVelocity: initialSpringVelocity
			)
		])
	}
	
	/// Returns an action that changes the size of a sprite node to the given values with a damped spring.
	///
	/// ```swift
	/// sprite.run(
	/// 	.resize(
	/// 		toWidth: 120,
	/// 		height: 80,
	/// 		duration: 0.5,
	/// 		springDamping: 0.5,
	/// 		initialSpringVelocity: 0
	/// 	)
	/// )
	/// ```
	///
	/// - Parameters:
	///   - width: The width to change to.
	///   - height: The height to change to.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on an `SKSpriteNode`.
	static func resize(
		toWidth width: CGFloat,
		height: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		.group([
			resize(
				toWidth: width,
				duration: duration,
				springDamping: springDamping,
				initialSpringVelocity: initialSpringVelocity
			),
			resize(
				toHeight: height,
				duration: duration,
				springDamping: springDamping,
				initialSpringVelocity: initialSpringVelocity
			)
		])
	}
	
}
