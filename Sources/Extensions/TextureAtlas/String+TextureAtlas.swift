import SpriteKit

public extension String {
	
	/// A texture atlas with the receiver as the name.
	///
	/// ```swift
	/// let frames = "Run".textureAtlas.textures
	/// ```
	var textureAtlas: SKTextureAtlas {
		SKTextureAtlas(named: self)
	}
	
}
