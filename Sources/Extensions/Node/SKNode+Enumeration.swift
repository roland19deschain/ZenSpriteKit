import SpriteKit

public extension SKNode {
	
	/// Calls the closure for every descendant of the receiver, depth-first.
	///
	/// Every child is visited before its own children. Set the `stop` flag to `true`
	/// to stop the enumeration.
	///
	/// ```swift
	/// scene.recursivelyEnumerateChildren { node, stop in
	/// 	if node.name == "player" {
	/// 		stop.pointee = true
	/// 	}
	/// }
	/// ```
	///
	/// - Parameter closure: The closure called with a descendant and the flag that stops the enumeration.
	func recursivelyEnumerateChildren(
		using closure: (SKNode, UnsafeMutablePointer<ObjCBool>) -> Void
	) {
		var stop: ObjCBool = false
		withUnsafeMutablePointer(to: &stop) { stop in
			recursivelyEnumerateChildren(
				using: closure,
				stop: stop
			)
		}
	}
	
}

// MARK: - Enumeration

private extension SKNode {
	
	/// Calls the closure for the children of the receiver and their descendants until `stop` is set.
	func recursivelyEnumerateChildren(
		using closure: (SKNode, UnsafeMutablePointer<ObjCBool>) -> Void,
		stop: UnsafeMutablePointer<ObjCBool>
	) {
		for child in children {
			guard !stop.pointee.boolValue else {
				break
			}
			
			closure(child, stop)
			
			child.recursivelyEnumerateChildren(
				using: closure,
				stop: stop
			)
		}
	}
	
}
