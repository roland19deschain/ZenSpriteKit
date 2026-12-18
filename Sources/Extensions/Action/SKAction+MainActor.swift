import SpriteKit

extension SKAction {
	
	/// Returns a custom action whose block runs on the main actor.
	///
	/// SpriteKit calls the blocks of custom actions on the main thread, while it updates the scene,
	/// so the block can access nodes, which are isolated to the main actor.
	///
	/// - Parameters:
	///   - duration: The duration of the action, in seconds.
	///   - actionBlock: The block called on every frame with the node and the time since the start of the action.
	/// - Returns: A custom action.
	static func customMainActorAction(
		withDuration duration: TimeInterval,
		actionBlock: @escaping @MainActor (SKNode, CGFloat) -> Void
	) -> SKAction {
		.customAction(
			withDuration: duration
		) { node, elapsedTime in
			let target = MainThreadNode(node: node)
			MainActor.assumeIsolated {
				actionBlock(target.node, elapsedTime)
			}
		}
	}
	
}

// MARK: - MainThreadNode

/// A node passed from the block of a custom action to the main actor.
///
/// `@unchecked Sendable` is safe: SpriteKit calls the blocks of custom actions on the main thread,
/// and the node is used only inside `MainActor.assumeIsolated`. On platforms where nodes are
/// isolated to the main actor the wrapper is not needed, but it keeps the code the same everywhere.
private struct MainThreadNode: @unchecked Sendable {
	let node: SKNode
}
