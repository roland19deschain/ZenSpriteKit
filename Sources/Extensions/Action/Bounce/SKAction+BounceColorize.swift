import SpriteKit

public extension SKAction {
	
	/// Returns an action that changes the color blend factor of a sprite node with a damped spring.
	///
	/// - Parameters:
	///   - colorBlendFactor: The color blend factor to change to, from `0` to `1`.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring: values close to `0` oscillate more,
	///     `1` settles without oscillation. Values outside `0...1` are clamped.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance:
	///     `1` corresponds to the whole distance per second.
	/// - Returns: An action to run on an `SKSpriteNode`.
	static func colorize(
		to colorBlendFactor: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		animate(
			.colorBlendFactor,
			by: nil,
			to: colorBlendFactor,
			duration: duration,
			springDamping: springDamping,
			initialSpringVelocity: initialSpringVelocity
		)
	}
	
}
