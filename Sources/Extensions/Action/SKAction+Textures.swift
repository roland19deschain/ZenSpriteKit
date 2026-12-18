import SpriteKit

public extension SKAction {
	
	/// Returns an action that endlessly animates the texture of a sprite node.
	///
	/// ```swift
	/// sprite.run(.infiniteAnimate("Run".textureAtlas.textures, timePerFrame: 1 / 12))
	/// ```
	///
	/// - Parameters:
	///   - textures: The textures to show one after another.
	///   - timePerFrame: The time each texture is shown, in seconds.
	///   - resize: Pass `true` to resize the sprite to the size of every texture.
	///   - restore: Pass `true` to restore the original texture of the sprite when the action stops.
	/// - Returns: An endless texture animation action.
	static func infiniteAnimate(
		_ textures: [SKTexture],
		timePerFrame: TimeInterval = 1 / 60,
		resize: Bool = false,
		restore: Bool = false
	) -> SKAction {
		.animate(
			with: textures,
			timePerFrame: timePerFrame,
			resize: resize,
			restore: restore
		).infinite
	}
	
	/// Returns an action that animates the texture of a sprite node once.
	///
	/// - Parameters:
	///   - textures: The textures to show one after another.
	///   - timePerFrame: The time each texture is shown, in seconds.
	///   - resize: Pass `true` to resize the sprite to the size of every texture.
	///   - restore: Pass `true` to restore the original texture of the sprite when the action completes,
	///     `false` to keep the last texture.
	/// - Returns: A texture animation action.
	static func animate(
		_ textures: [SKTexture],
		timePerFrame: TimeInterval = 1 / 60,
		resize: Bool = false,
		restore: Bool = false
	) -> SKAction {
		.animate(
			with: textures,
			timePerFrame: timePerFrame,
			resize: resize,
			restore: restore
		)
	}
	
}
