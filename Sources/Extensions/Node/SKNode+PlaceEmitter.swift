import SpriteKit

public extension SKNode {
	
	/// Adds the emitter to the receiver and removes it when all its particles disappear.
	///
	/// The simulation of the emitter is reset before it is added. The method does nothing
	/// if the emitter already has a parent.
	///
	/// ```swift
	/// node.place(splash: explosion, target: scene)
	/// ```
	///
	/// - Parameters:
	///   - emitterNode: An emitter with a limited number of particles to emit.
	///   - target: The node that renders the particles, or `nil` to keep the current target of the emitter.
	func place(
		splash emitterNode: SKEmitterNode,
		target: SKNode? = nil
	) {
		guard emitterNode.parent == nil else {
			return
		}
		emitterNode.resetSimulation()
		
		if target != nil {
			emitterNode.targetNode = target
		}
		
		addChild(emitterNode)
		
		emitterNode.run(
			.sequence([
				.wait(forDuration: emitterNode.duration),
				.removeFromParent()
			])
		)
	}
	
}
