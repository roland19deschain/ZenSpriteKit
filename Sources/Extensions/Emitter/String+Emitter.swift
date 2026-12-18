import SpriteKit

public extension String {
	
	/// An emitter node loaded from the archive with the receiver as the file name, or `nil` if there is no such file.
	///
	/// ```swift
	/// let sparks = "Sparks".emitter
	/// ```
	@MainActor var emitter: SKEmitterNode? {
		SKEmitterNode(fileNamed: self)
	}
	
}
