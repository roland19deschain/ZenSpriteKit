import SpriteKit

public extension SKNode {
	
	/// Runs the action with the given key, unless the node is already running an action with this key.
	///
	/// Unlike `run(_:withKey:)`, the method does not replace the running action.
	///
	/// ```swift
	/// node.tryRun(.scale(to: 1.2, duration: 0.2).pulse, withKey: "pulse")
	/// ```
	///
	/// - Parameters:
	///   - anAction: The action to run.
	///   - key: The key of the action.
	func tryRun(
		_ anAction: SKAction,
		withKey key: String
	) {
		guard action(forKey: key) == nil else {
			return
		}
		run(anAction, withKey: key)
	}
	
}
