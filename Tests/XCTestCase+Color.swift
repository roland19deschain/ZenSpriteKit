import XCTest
import SpriteKit

extension XCTestCase {
	
	/// Asserts that the RGBA components of the colors are equal.
	func assertColor(
		_ color: SKColor,
		equals expected: SKColor,
		file: StaticString = #filePath,
		line: UInt = #line
	) {
		var (r, g, b, a) = (CGFloat(0), CGFloat(0), CGFloat(0), CGFloat(0))
		var (er, eg, eb, ea) = (CGFloat(0), CGFloat(0), CGFloat(0), CGFloat(0))
		color.getRed(&r, green: &g, blue: &b, alpha: &a)
		expected.getRed(&er, green: &eg, blue: &eb, alpha: &ea)
		XCTAssertEqual(r, er, accuracy: 1e-3, file: file, line: line)
		XCTAssertEqual(g, eg, accuracy: 1e-3, file: file, line: line)
		XCTAssertEqual(b, eb, accuracy: 1e-3, file: file, line: line)
		XCTAssertEqual(a, ea, accuracy: 1e-3, file: file, line: line)
	}
	
}
