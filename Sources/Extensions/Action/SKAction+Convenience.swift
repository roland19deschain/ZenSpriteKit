import SpriteKit
import ZenSwift

// MARK: - Static

public extension SKAction {
	
	/// An action that does nothing.
	static var empty: SKAction {
		SKAction()
	}
	
	/// Returns an action that removes the node from its parent after the given delay.
	///
	/// ```swift
	/// explosion.run(.removeFromParentAfterDelay(2))
	/// ```
	///
	/// - Parameter delay: The time to wait before removing the node, in seconds.
	/// - Returns: A sequence of a wait action and a remove action.
	static func removeFromParentAfterDelay(
		_ delay: TimeInterval
	) -> SKAction {
		.sequence([
			.wait(forDuration: delay),
			.removeFromParent()
		])
	}
	
	/// Returns an action that rotates a node endlessly.
	///
	/// ```swift
	/// spinner.run(.rotateInfinite(turnover: 1, isClockwise: true))
	/// ```
	///
	/// - Parameters:
	///   - duration: The duration of one full turn, in seconds.
	///   - isClockwise: Pass `true` to rotate clockwise, `false` to rotate counterclockwise.
	/// - Returns: An endless rotation action.
	static func rotateInfinite(
		turnover duration: TimeInterval,
		isClockwise: Bool = false
	) -> SKAction {
		let angle: CGFloat = 360.radians * (isClockwise ? -1 : 1)
		return .rotate(
			byAngle: angle,
			duration: duration
		).infinite
	}
	
}

// MARK: - Instance

public extension SKAction {
	
	/// The receiver with the `easeInEaseOut` timing mode.
	///
	/// - Important: The property sets the timing mode of the receiver itself and returns it.
	var easeInEaseOut: SKAction {
		timingMode = .easeInEaseOut
		return self
	}
	
	/// The receiver with the `easeIn` timing mode.
	///
	/// - Important: The property sets the timing mode of the receiver itself and returns it.
	var easeIn: SKAction {
		timingMode = .easeIn
		return self
	}
	
	/// The receiver with the `easeOut` timing mode.
	///
	/// - Important: The property sets the timing mode of the receiver itself and returns it.
	var easeOut: SKAction {
		timingMode = .easeOut
		return self
	}
	
	/// A sequence of the receiver and its reversed action.
	///
	/// ```swift
	/// button.run(SKAction.scale(to: 1.1, duration: 0.2).pulse)
	/// ```
	var pulse: SKAction {
		.sequence([self, reversed()])
	}
	
	/// An endless repetition of the receiver.
	var infinite: SKAction {
		.repeatForever(self)
	}
	
	/// An endless repetition of the sequence of the receiver and its reversed action.
	var infinitePulse: SKAction {
		.repeatForever(pulse)
	}
	
}
