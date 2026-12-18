import XCTest
import SpriteKit
@testable import ZenSpriteKit

@MainActor final class ActionTests: XCTestCase {
	
	// MARK: - Bounce
	
	func testBounceActionsReachFinalValues() throws {
		let runner = try XCTUnwrap(SceneRunner())
		let node = SKNode()
		node.alpha = 0
		runner.scene.addChild(node)
		node.run(
			[
				.fadeIn(withDuration: 0.5, springDamping: 0.5, initialSpringVelocity: 0),
				.move(by: CGVector(dx: 10, dy: -20), duration: 0.5, springDamping: 1, initialSpringVelocity: 0),
				.rotate(toAngle: .pi, duration: 0.5, springDamping: 0.3, initialSpringVelocity: 1),
				.scale(to: 2, duration: 0.5, springDamping: 0.7, initialSpringVelocity: 0)
			].group
		)
		runner.advance(by: 0.1)
		XCTAssertNotEqual(node.position, CGPoint(x: 10, y: -20))
		runner.advance(by: 0.5)
		XCTAssertEqual(node.alpha, 1, accuracy: 1e-5)
		XCTAssertEqual(node.position, CGPoint(x: 10, y: -20))
		XCTAssertEqual(node.zRotation, .pi, accuracy: 1e-5)
		XCTAssertEqual(node.xScale, 2, accuracy: 1e-5)
		XCTAssertEqual(node.yScale, 2, accuracy: 1e-5)
	}
	
	func testBounceActionRunsOnSeveralNodes() throws {
		// The initial value used to be captured on the first run, so the other nodes
		// were moved to the final position of the first one.
		let runner = try XCTUnwrap(SceneRunner())
		let first = SKNode()
		let second = SKNode()
		second.position = CGPoint(x: 100, y: 100)
		runner.scene.addChildren([first, second])
		let action = SKAction.move(by: CGVector(dx: 10, dy: 0), duration: 0.5, springDamping: 0.5, initialSpringVelocity: 0)
		first.run(action)
		second.run(action)
		runner.advance(by: 0.75)
		XCTAssertEqual(first.position, CGPoint(x: 10, y: 0))
		XCTAssertEqual(second.position, CGPoint(x: 110, y: 100))
	}
	
	func testBounceActionRunsRepeatedly() throws {
		// A repeated or rerun action used to start from the initial value of its first run.
		let runner = try XCTUnwrap(SceneRunner())
		let node = SKNode()
		runner.scene.addChild(node)
		let action = SKAction.moveBy(x: 10, y: 0, duration: 0.5, springDamping: 1, initialSpringVelocity: 0)
		node.run(.repeat(action, count: 3))
		runner.advance(by: 1.75)
		XCTAssertEqual(node.position.x, 30, accuracy: 1e-3)
		node.run(action)
		runner.advance(by: 0.75)
		XCTAssertEqual(node.position.x, 40, accuracy: 1e-3)
	}
	
	func testBounceSpeedReachesFinalValue() throws {
		let runner = try XCTUnwrap(SceneRunner())
		let node = SKNode()
		runner.scene.addChild(node)
		node.run(.speed(to: 3, duration: 0.3, springDamping: 1, initialSpringVelocity: 0))
		runner.advanceInRealTime(by: 0.5)
		XCTAssertEqual(node.speed, 3, accuracy: 1e-5)
	}
	
	func testBounceSpriteActionsReachFinalValues() throws {
		let runner = try XCTUnwrap(SceneRunner())
		let sprite = SKSpriteNode(color: .red, size: CGSize(width: 10, height: 10))
		runner.scene.addChild(sprite)
		sprite.run(
			[
				.resize(toWidth: 30, height: 40, duration: 0.5, springDamping: 0.5, initialSpringVelocity: 0),
				.colorize(to: 0.5, duration: 0.5, springDamping: 1, initialSpringVelocity: 0)
			].group
		)
		runner.advance(by: 0.75)
		XCTAssertEqual(sprite.size, CGSize(width: 30, height: 40))
		XCTAssertEqual(sprite.colorBlendFactor, 0.5, accuracy: 1e-5)
	}
	
	func testKeyPathAnimation() throws {
		let runner = try XCTUnwrap(SceneRunner())
		let node = SKNode()
		runner.scene.addChild(node)
		node.run(
			.animate(
				keyPath: \SKNode.zPosition,
				by: 10,
				duration: 0.5,
				springDamping: 0.5,
				initialSpringVelocity: 0
			)
		)
		runner.advance(by: 0.75)
		XCTAssertEqual(node.zPosition, 10, accuracy: 1e-5)
	}
	
	func testSpringCurve() {
		let curve = SpringCurve(
			initialValue: 2,
			finalValue: 12,
			duration: 1,
			springDamping: 0.5,
			initialSpringVelocity: 0
		)
		XCTAssertEqual(curve.value(at: 0), 2, accuracy: 1e-9)
		XCTAssertEqual(curve.value(at: 1), 12)
		XCTAssertEqual(curve.value(at: 2), 12)
		let critical = SpringCurve(
			initialValue: 2,
			finalValue: 12,
			duration: 1,
			springDamping: 5,
			initialSpringVelocity: 0
		)
		XCTAssertEqual(critical.value(at: 0), 2, accuracy: 1e-9)
		XCTAssertLessThan(critical.value(at: 0.5), 12)
	}
	
	// MARK: - Colorize
	
	func testColorizeShape() throws {
		let runner = try XCTUnwrap(SceneRunner())
		let shape = SKShapeNode(rectOf: CGSize(width: 10, height: 10))
		runner.scene.addChild(shape)
		let from = SKColor(red: 1, green: 0, blue: 0, alpha: 1)
		let to = SKColor(red: 0, green: 0, blue: 1, alpha: 1)
		shape.run(.colorizeShape(from: from, to: to, duration: 0.5))
		runner.advance(by: 0.75)
		assertColor(shape.fillColor, equals: to)
		assertColor(shape.strokeColor, equals: to)
	}
	
	func testColorizeSystemColor() throws {
		// The components were read with getRed, which raises an exception on macOS
		// for catalog colors and returns nothing on iOS for colors in other color spaces.
		let runner = try XCTUnwrap(SceneRunner())
		let shape = SKShapeNode(rectOf: CGSize(width: 10, height: 10))
		runner.scene.addChild(shape)
		#if os(macOS)
		let from = SKColor.labelColor
		#else
		let from = SKColor.label
		#endif
		let to = SKColor(white: 0.5, alpha: 1)
		shape.run(.colorizeShape(from: from, to: to, duration: 0.5))
		runner.advance(by: 0.75)
		assertColor(shape.fillColor, equals: SKColor(red: 0.5, green: 0.5, blue: 0.5, alpha: 1))
	}
	
	func testColorizeWithZeroDuration() throws {
		// A zero duration used to produce a NaN fraction.
		let runner = try XCTUnwrap(SceneRunner())
		let label = SKLabelNode(text: "Text")
		runner.scene.addChild(label)
		let to = SKColor(red: 0, green: 0, blue: 1, alpha: 1)
		label.run(.colorizeLabel(from: SKColor(red: 1, green: 0, blue: 0, alpha: 1), to: to, duration: 0))
		runner.advance(by: 0.1)
		assertColor(try XCTUnwrap(label.fontColor), equals: to)
	}
	
	func testColorizeLabel() throws {
		let runner = try XCTUnwrap(SceneRunner())
		let label = SKLabelNode(text: "Text")
		runner.scene.addChild(label)
		let to = SKColor(red: 0, green: 1, blue: 0, alpha: 1)
		label.run(.colorizeLabel(from: SKColor(red: 1, green: 0, blue: 0, alpha: 1), to: to, duration: 0.5))
		runner.advance(by: 0.75)
		assertColor(try XCTUnwrap(label.fontColor), equals: to)
	}
	
	// MARK: - Convenience
	
	func testConvenienceActions() {
		let move = SKAction.moveBy(x: 10, y: 0, duration: 1)
		XCTAssertEqual(move.pulse.duration, 2, accuracy: 1e-9)
		XCTAssertEqual([move, move].sequence.duration, 2, accuracy: 1e-9)
		XCTAssertEqual([move, move].group.duration, 1, accuracy: 1e-9)
		XCTAssertEqual(SKAction.moveBy(x: 1, y: 0, duration: 1).easeIn.timingMode, .easeIn)
		XCTAssertEqual(SKAction.moveBy(x: 1, y: 0, duration: 1).easeOut.timingMode, .easeOut)
		XCTAssertEqual(SKAction.moveBy(x: 1, y: 0, duration: 1).easeInEaseOut.timingMode, .easeInEaseOut)
		XCTAssertEqual(SKAction.removeFromParentAfterDelay(3).duration, 3, accuracy: 1e-9)
		XCTAssertEqual(lerp(from: 10, to: 20, fraction: 0.25), 12.5)
	}
	
	func testRemoveFromParentAfterDelay() throws {
		let runner = try XCTUnwrap(SceneRunner())
		let node = SKNode()
		runner.scene.addChild(node)
		node.run(.removeFromParentAfterDelay(0.5))
		runner.advance(by: 0.25)
		XCTAssertNotNil(node.parent)
		runner.advance(by: 0.5)
		XCTAssertNil(node.parent)
	}
	
	func testRotateInfinite() throws {
		let runner = try XCTUnwrap(SceneRunner())
		let node = SKNode()
		runner.scene.addChild(node)
		node.run(.rotateInfinite(turnover: 1, isClockwise: true))
		runner.advance(by: 0.25)
		// The action starts on the next frame.
		XCTAssertEqual(node.zRotation, -.pi / 2, accuracy: 0.1)
	}
	
}
