import CoreGraphics
import Foundation

/// The curve of a damped spring that moves a value from its initial value to the final one.
struct SpringCurve: Sendable, Equatable {
	
	// MARK: - Stored Properties
	
	/// The value the spring settles at.
	let finalValue: CGFloat
	private let duration: CGFloat
	private let damping: CGFloat
	private let fullDistance: CGFloat
	private let naturalFrequency: CGFloat
	private let dampedFrequency: CGFloat
	private let dampingRatio: CGFloat
	
	// MARK: - Life Cycle
	
	/// Creates the curve of a spring.
	///
	/// - Parameters:
	///   - initialValue: The value at the start of the animation.
	///   - finalValue: The value at the end of the animation.
	///   - duration: The duration of the animation, in seconds.
	///   - springDamping: The damping ratio, clamped to `0...1` (excluding zero).
	///   - initialSpringVelocity: The initial velocity relative to the animated distance.
	init(
		initialValue: CGFloat,
		finalValue: CGFloat,
		duration: TimeInterval,
		springDamping: CGFloat,
		initialSpringVelocity: CGFloat
	) {
		let damping: CGFloat = switch springDamping {
		case .ulpOfOne...1: springDamping
		case ...0: .ulpOfOne
		default: 1
		}
		let fullDistance: CGFloat = finalValue - initialValue
		let balancer: CGFloat = damping == 1 ? 10 : 8 / damping
		let naturalFrequency: CGFloat = balancer / CGFloat(duration)
		let dampedFrequency: CGFloat = naturalFrequency * sqrt(1 - pow(damping, 2))
		let dampingRatio: CGFloat = if damping == 1 {
			(naturalFrequency - initialSpringVelocity) * fullDistance
		} else {
			(damping * naturalFrequency - initialSpringVelocity) * fullDistance / dampedFrequency
		}
		self.finalValue = finalValue
		self.duration = CGFloat(duration)
		self.damping = damping
		self.fullDistance = fullDistance
		self.naturalFrequency = naturalFrequency
		self.dampedFrequency = dampedFrequency
		self.dampingRatio = dampingRatio
	}
	
	// MARK: - Value
	
	/// Returns the value of the spring at the given time since the start of the animation.
	///
	/// - Parameter elapsedTime: The time since the start of the animation, in seconds.
	/// - Returns: The value on the curve, or the final value when the animation is over.
	func value(at elapsedTime: CGFloat) -> CGFloat {
		guard elapsedTime < duration else {
			return finalValue
		}
		let dampingExp: CGFloat = exp(-damping * naturalFrequency * elapsedTime)
		if damping == 1 {
			let multiplier: CGFloat = fullDistance + dampingRatio * elapsedTime
			return finalValue - dampingExp * multiplier
		}
		let a: CGFloat = fullDistance * cos(dampedFrequency * elapsedTime)
		let b: CGFloat = dampingRatio * sin(dampedFrequency * elapsedTime)
		return finalValue - dampingExp * (a + b)
	}
	
}
