import SpriteKit

extension SKAction {
	
	/// Returns an action that animates the property of a node with a damped spring.
	///
	/// The initial value is read when the action starts. The property is changed by `by`
	/// or, if it is `nil`, to `to`.
	///
	/// - Parameters:
	///   - property: The property to animate.
	///   - by: The amount to change the property by.
	///   - to: The value to change the property to, used when `by` is `nil`.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio of the spring.
	///   - initialSpringVelocity: The initial velocity of the spring relative to the animated distance.
	/// - Returns: The animation action, or an empty action if both `by` and `to` are `nil`.
	static func animate(
		_ property: SpringAnimatedProperty,
		by: CGFloat?,
		to: CGFloat?,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) -> SKAction {
		guard by != nil || to != nil else {
			return .empty
		}
		var curve: SpringCurve?
		
		return .customMainActorAction(
			withDuration: duration
		) { node, elapsedTime in
			if curve == nil, let initialValue = property.value(node) {
				let finalValue: CGFloat = by.map { initialValue + $0 } ?? to ?? initialValue
				curve = SpringCurve(
					initialValue: initialValue,
					finalValue: finalValue,
					duration: duration,
					springDamping: springDamping,
					initialSpringVelocity: initialSpringVelocity
				)
			}
			guard let curve else {
				return
			}
			property.setValue(node, curve.value(at: elapsedTime))
		}
	}
	
}
