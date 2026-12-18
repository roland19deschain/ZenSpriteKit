import SpriteKit

public extension SKEmitterNode {
	
	/// Makes the particles of the emitter a solid color.
	///
	/// Removes the color sequence of the particles and sets their color blend factor to `1`.
	///
	/// ```swift
	/// sparks.fillParticles(with: .yellow)
	/// ```
	///
	/// - Parameter color: The color of the particles.
	func fillParticles(with color: SKColor) {
		particleColorSequence = nil
		particleColorBlendFactor = 1
		particleColor = color
	}
	
}
