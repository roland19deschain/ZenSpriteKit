import SpriteKit

public extension SKNode {
	
	/// Makes the position of the receiver follow the position of the given node with a constraint.
	///
	/// - Important: The method replaces all constraints of the receiver.
	///
	/// - Parameter node: The node whose position the receiver follows.
	func bind(to node: SKNode) {
		constraints = [
			.distance(.zero, to: node)
		]
	}
	
}
