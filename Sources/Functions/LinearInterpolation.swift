import CoreGraphics

/// Returns the value between two values at the given fraction.
///
/// ```swift
/// lerp(from: 10, to: 20, fraction: 0.25) // 12.5
/// ```
///
/// - Parameters:
///   - from: The value at the fraction of `0`.
///   - to: The value at the fraction of `1`.
///   - fraction: The position between the values, typically in the `0...1` range.
/// - Returns: The interpolated value.
func lerp(
	from: CGFloat,
	to: CGFloat,
	fraction: CGFloat
) -> CGFloat {
	(to - from) * fraction + from
}
