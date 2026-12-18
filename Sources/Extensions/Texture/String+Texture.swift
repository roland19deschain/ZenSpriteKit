import SpriteKit

public extension String {
	
	/// A texture created from the image with the receiver as the name.
	///
	/// ```swift
	/// let sprite = SKSpriteNode(texture: "Player".texture)
	/// ```
	var texture: SKTexture {
		SKTexture(imageNamed: self)
	}
	
}
