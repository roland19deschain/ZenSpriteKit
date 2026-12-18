import SpriteKit
import Metal
import QuartzCore

/// Runs the actions of a scene without a view, advancing the time manually.
@MainActor final class SceneRunner {
	
	// MARK: - Stored Properties
	
	let scene = SKScene(size: CGSize(width: 100, height: 100))
	private let renderer: SKRenderer
	/// The current time of the scene. SpriteKit does not advance the actions of a scene whose time starts at zero.
	private var time: TimeInterval = CACurrentMediaTime()
	
	// MARK: - Life Cycle
	
	init?() {
		guard let device = MTLCreateSystemDefaultDevice() else {
			return nil
		}
		renderer = SKRenderer(device: device)
		renderer.scene = scene
		renderer.update(atTime: time)
	}
	
	// MARK: - Controls
	
	/// Advances the time of the scene in equal steps, running its actions.
	///
	/// - Parameters:
	///   - seconds: The time to advance by.
	///   - steps: The number of updates.
	func advance(
		by seconds: TimeInterval,
		steps: Int = 30
	) {
		for _ in 0..<steps {
			time += seconds / TimeInterval(steps)
			renderer.update(atTime: time)
		}
	}
	
	/// Advances the time of the scene in real time.
	///
	/// Changing the speed of a node rebases its actions on the real time,
	/// so the actions that change the speed must be run in real time.
	///
	/// - Parameter seconds: The time to advance by.
	func advanceInRealTime(by seconds: TimeInterval) {
		let end: TimeInterval = CACurrentMediaTime() + seconds
		while CACurrentMediaTime() < end {
			Thread.sleep(forTimeInterval: 1.0 / 120)
			time = CACurrentMediaTime()
			renderer.update(atTime: time)
		}
	}
	
}
