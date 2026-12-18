import SpriteKit

public extension Array where Element == SKAction {
	
	/// An action that runs the actions of the array in parallel.
	///
	/// ```swift
	/// node.run([.fadeIn(withDuration: 0.3), .scale(to: 1, duration: 0.3)].group)
	/// ```
	var group: SKAction {
		.group(self)
	}
	
	/// An action that runs the actions of the array one after another.
	var sequence: SKAction {
		.sequence(self)
	}
	
}
