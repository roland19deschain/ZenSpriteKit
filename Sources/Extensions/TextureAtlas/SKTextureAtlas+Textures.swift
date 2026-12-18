import SpriteKit

public extension SKTextureAtlas {
	
	/// The textures of the atlas, in the order of `textureNames`.
	var textures: [SKTexture] {
		textureNames.map {
			textureNamed($0)
		}
	}
	
}
