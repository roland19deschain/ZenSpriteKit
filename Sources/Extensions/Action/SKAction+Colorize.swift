import SpriteKit

public extension SKAction {
	
	/// Returns an action that changes both the fill and the stroke colors of a shape node.
	///
	/// The colors are interpolated linearly in the RGBA color space.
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
		var (fr, fg, fb, fa) = (CGFloat(0), CGFloat(0), CGFloat(0), CGFloat(0))
		var (tr, tg, tb, ta) = (CGFloat(0), CGFloat(0), CGFloat(0), CGFloat(0))
		
		from.getRed(&fr, green: &fg, blue: &fb, alpha: &fa)
		to.getRed(&tr, green: &tg, blue: &tb, alpha: &ta)
		
		return .customMainActorAction(
			withDuration: duration
		) { node, elapsedTime in
			guard let shapeNode = node as? SKShapeNode else {
				return
			}
			let fraction: CGFloat = elapsedTime / CGFloat(duration)
			let currentColor = SKColor(
				red: lerp(from: fr, to: tr, fraction: fraction),
				green: lerp(from: fg, to: tg, fraction: fraction),
				blue: lerp(from: fb, to: tb, fraction: fraction),
				alpha: lerp(from: fa, to: ta, fraction: fraction)
			)
			shapeNode.fillColor = currentColor
			shapeNode.strokeColor = currentColor
		}
	}
	
	/// Returns an action that changes the text color of a label node.
	///
	/// The colors are interpolated linearly in the RGBA color space. If the label has an attributed text,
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
		var (fr, fg, fb, fa) = (CGFloat(0), CGFloat(0), CGFloat(0), CGFloat(0))
		var (tr, tg, tb, ta) = (CGFloat(0), CGFloat(0), CGFloat(0), CGFloat(0))
		
		from.getRed(&fr, green: &fg, blue: &fb, alpha: &fa)
		to.getRed(&tr, green: &tg, blue: &tb, alpha: &ta)
		
		return .customMainActorAction(
			withDuration: duration
		) { node, elapsedTime in
			guard let labelNode = node as? SKLabelNode else {
				return
			}
			let fraction: CGFloat = elapsedTime / CGFloat(duration)
			let currentColor = SKColor(
				red: lerp(from: fr, to: tr, fraction: fraction),
				green: lerp(from: fg, to: tg, fraction: fraction),
				blue: lerp(from: fb, to: tb, fraction: fraction),
				alpha: lerp(from: fa, to: ta, fraction: fraction)
			)
			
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
