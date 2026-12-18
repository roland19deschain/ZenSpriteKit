import SpriteKit

public extension SKAction {
	
	/// Returns an action that changes both the fill and the stroke colors of a shape node.
	///
	/// The colors are converted to the sRGB color space and interpolated linearly, so any color is supported,
	/// including grayscale, catalog and dynamic colors.
	///
	/// ```swift
	/// shape.run(.colorizeShape(from: .red, to: .blue, duration: 0.3))
	/// ```
	///
	/// - Parameters:
	///   - from: The color at the start of the action.
	///   - to: The color at the end of the action.
	///   - duration: The duration of the action, in seconds.
	/// - Returns: An action to run on an `SKShapeNode`.
	static func colorizeShape(
		from: SKColor,
		to: SKColor,
		duration: TimeInterval
	) -> SKAction {
		let fromColor = RGBAColor(from)
		let toColor = RGBAColor(to)
		
		return .customMainActorAction(
			withDuration: duration
		) { node, elapsedTime in
			guard let shapeNode = node as? SKShapeNode else {
				return
			}
			let fraction: CGFloat = duration > 0 ? min(elapsedTime / CGFloat(duration), 1) : 1
			let currentColor = fromColor.interpolated(
				to: toColor,
				fraction: fraction
			).color
			shapeNode.fillColor = currentColor
			shapeNode.strokeColor = currentColor
		}
	}
	
	/// Returns an action that changes the text color of a label node.
	///
	/// The colors are converted to the sRGB color space and interpolated linearly. If the label has an attributed text,
	/// the foreground color of the whole text is changed, otherwise the font color.
	///
	/// - Parameters:
	///   - from: The color at the start of the action.
	///   - to: The color at the end of the action.
	///   - duration: The duration of the action, in seconds.
	/// - Returns: An action to run on an `SKLabelNode`.
	static func colorizeLabel(
		from: SKColor,
		to: SKColor,
		duration: TimeInterval
	) -> SKAction {
		let fromColor = RGBAColor(from)
		let toColor = RGBAColor(to)
		
		return .customMainActorAction(
			withDuration: duration
		) { node, elapsedTime in
			guard let labelNode = node as? SKLabelNode else {
				return
			}
			let fraction: CGFloat = duration > 0 ? min(elapsedTime / CGFloat(duration), 1) : 1
			let currentColor = fromColor.interpolated(
				to: toColor,
				fraction: fraction
			).color
			
			if let attributedText = labelNode.attributedText {
				let mutableAttributedText = NSMutableAttributedString(
					attributedString: attributedText
				)
				let range = NSRange(
					location: 0,
					length: mutableAttributedText.length
				)
				mutableAttributedText.addAttribute(
					.foregroundColor,
					value: currentColor,
					range: range
				)
				labelNode.attributedText = mutableAttributedText
			} else {
				labelNode.fontColor = currentColor
			}
		}
	}
	
}
