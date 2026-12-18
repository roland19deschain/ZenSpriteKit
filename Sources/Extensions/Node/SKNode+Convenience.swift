import SpriteKit

public extension SKNode {
	
	/// A new empty node.
	static var empty: SKNode {
		SKNode()
	}
	
	/// Adds the nodes to the end of the list of the children of the receiver.
	///
	/// - Parameter nodes: The nodes to add. They must not have a parent.
	func addChildren(_ nodes: [SKNode]) {
		nodes.forEach {
			addChild($0)
		}
	}
	
}
