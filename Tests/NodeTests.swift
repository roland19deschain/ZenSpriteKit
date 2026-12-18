import XCTest
import SpriteKit
@testable import ZenSpriteKit

@MainActor final class NodeTests: XCTestCase {
	
	// MARK: - SKNode
	
	func testTryRunDoesNotReplaceRunningAction() {
		let node = SKNode()
		let first = SKAction.wait(forDuration: 10)
		node.tryRun(first, withKey: "key")
		node.tryRun(.wait(forDuration: 20), withKey: "key")
		XCTAssertEqual(node.action(forKey: "key")?.duration, 10)
	}
	
	func testAddChildrenAndBind() {
		let parent = SKNode.empty
		let first = SKNode()
		let second = SKNode()
		parent.addChildren([first, second])
		XCTAssertEqual(parent.children, [first, second])
		first.bind(to: second)
		XCTAssertEqual(first.constraints?.count, 1)
	}
	
	func testRecursiveEnumeration() {
		let root = SKNode()
		let a = SKNode()
		a.name = "a"
		let a1 = SKNode()
		a1.name = "a1"
		let b = SKNode()
		b.name = "b"
		a.addChild(a1)
		root.addChildren([a, b])
		var names: [String] = []
		root.recursivelyEnumerateChildren { node, _ in
			names.append(node.name ?? "")
		}
		XCTAssertEqual(names, ["a", "a1", "b"])
		names = []
		root.recursivelyEnumerateChildren { node, stop in
			names.append(node.name ?? "")
			stop.pointee = ObjCBool(node.name == "a1")
		}
		XCTAssertEqual(names, ["a", "a1"])
	}
	
	// MARK: - SKEmitterNode
	
	func testEmitterIntrospectionAndColor() {
		let emitter = SKEmitterNode()
		emitter.particleLifetime = 2
		emitter.particleLifetimeRange = 1
		emitter.numParticlesToEmit = 10
		emitter.particleBirthRate = 5
		XCTAssertEqual(emitter.lifeTime, 2.5)
		XCTAssertEqual(emitter.duration, 4.5)
		let red = SKColor(red: 1, green: 0, blue: 0, alpha: 1)
		emitter.fillParticles(with: red)
		XCTAssertNil(emitter.particleColorSequence)
		XCTAssertEqual(emitter.particleColorBlendFactor, 1)
		assertColor(emitter.particleColor, equals: red)
	}
	
	func testDurationOfEmitterWithoutParticles() throws {
		// A zero birth rate used to produce a NaN or infinite duration, so a placed splash was never removed.
		let emitter = SKEmitterNode()
		emitter.particleLifetime = 1
		emitter.particleBirthRate = 0
		XCTAssertEqual(emitter.duration, 0)
		emitter.numParticlesToEmit = 5
		XCTAssertEqual(emitter.duration, 0)
		let runner = try XCTUnwrap(SceneRunner())
		runner.scene.place(splash: emitter)
		runner.advance(by: 0.1)
		XCTAssertNil(emitter.parent)
	}
	
	func testDurationOfEndlessEmitter() {
		let emitter = SKEmitterNode()
		emitter.particleLifetime = 2
		emitter.particleBirthRate = 10
		emitter.numParticlesToEmit = 0
		XCTAssertEqual(emitter.duration, 2)
	}
	
	func testPlaceSplashRemovesEmitter() throws {
		let runner = try XCTUnwrap(SceneRunner())
		let emitter = SKEmitterNode()
		emitter.particleLifetime = 0.1
		emitter.numParticlesToEmit = 1
		emitter.particleBirthRate = 10
		runner.scene.place(splash: emitter)
		XCTAssertEqual(emitter.parent, runner.scene)
		runner.advance(by: 0.5)
		XCTAssertNil(emitter.parent)
	}
	
	// MARK: - Other
	
	func testRangeZero() {
		XCTAssertEqual(SKRange.zero.lowerLimit, 0)
		XCTAssertEqual(SKRange.zero.upperLimit, 0)
	}
	
}
