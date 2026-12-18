import SpriteKit

extension SKAction {
	
	/// Returns an action that animates the property of a node with a damped spring.
	///
	/// The initial value is read from the node when the action starts on it, separately for every run,
	/// so the action can be run repeatedly and on several nodes at once. The property is changed by `by`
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
		var runs: SpringAnimationRuns?
		
		return .customMainActorAction(
			withDuration: duration
		) { node, elapsedTime in
			let storage = runs ?? SpringAnimationRuns(duration: duration)
			runs = storage
			let curve = storage.curve(
				for: node,
				at: elapsedTime
			) {
				guard let initialValue = property.value(node) else {
					return nil
				}
				let finalValue: CGFloat = by.map { initialValue + $0 } ?? to ?? initialValue
				return SpringCurve(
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
