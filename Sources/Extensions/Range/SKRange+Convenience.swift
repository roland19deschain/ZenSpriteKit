import SpriteKit

public extension SKRange {
	
	/// A range with both limits equal to `0`.
	static var zero: SKRange {
		SKRange(
			lowerLimit: 0,
			upperLimit: 0
		)
	}
	
}
