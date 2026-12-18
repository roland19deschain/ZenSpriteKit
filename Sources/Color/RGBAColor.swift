import SpriteKit

/// The red, green, blue and alpha components of a color in the sRGB color space.
struct RGBAColor: Sendable, Equatable {
	
	// MARK: - Stored Properties
	
	let red: CGFloat
	let green: CGFloat
	let blue: CGFloat
	let alpha: CGFloat
	
	// MARK: - Life Cycle
	
	/// Creates a color from its components in the sRGB color space.
	init(
		red: CGFloat,
		green: CGFloat,
		blue: CGFloat,
		alpha: CGFloat
	) {
		self.red = red
		self.green = green
		self.blue = blue
		self.alpha = alpha
	}
	
	/// Creates the components of the given color converted to the sRGB color space.
	///
	/// Any color that Core Graphics can convert is supported, including grayscale, catalog and dynamic colors.
	/// Colors that cannot be converted, such as pattern colors, become transparent black.
	///
	/// - Parameter color: The color to convert.
	init(_ color: SKColor) {
		guard
			let colorSpace = CGColorSpace(name: CGColorSpace.sRGB),
			let converted = color.cgColor.converted(to: colorSpace, intent: .defaultIntent, options: nil),
			let components = converted.components,
			components.count == 4
		else {
			self.init(red: 0, green: 0, blue: 0, alpha: 0)
			return
		}
		self.init(
			red: components[0],
			green: components[1],
			blue: components[2],
			alpha: components[3]
		)
	}
	
	// MARK: - Interpolation
	
	/// Returns the color between the receiver and the given color at the given fraction.
	///
	/// - Parameters:
	///   - color: The color at the fraction of `1`.
	///   - fraction: The position between the colors, in the `0...1` range.
	/// - Returns: The interpolated color.
	func interpolated(
		to color: RGBAColor,
		fraction: CGFloat
	) -> RGBAColor {
		RGBAColor(
			red: lerp(from: red, to: color.red, fraction: fraction),
			green: lerp(from: green, to: color.green, fraction: fraction),
			blue: lerp(from: blue, to: color.blue, fraction: fraction),
			alpha: lerp(from: alpha, to: color.alpha, fraction: fraction)
		)
	}
	
	// MARK: - Color
	
	/// The color with the components of the receiver.
	var color: SKColor {
		SKColor(
			red: red,
			green: green,
			blue: blue,
			alpha: alpha
		)
	}
	
}
