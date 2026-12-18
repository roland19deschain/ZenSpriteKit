import SpriteKit
import ZenSwift

public extension SKTexture {
	
	/// The name of the image the texture was created from, or `nil` if it cannot be determined.
	///
	/// - Warning: The name is parsed from the `description` of the texture, whose format is not documented.
	var name: String? {
		guard let substring = description.split(separator: "'")[safe: 1] else {
			return nil
		}
		return String(substring)
	}
	
}
