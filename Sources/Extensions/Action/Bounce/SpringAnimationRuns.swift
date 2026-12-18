import SpriteKit

/// The spring curves of the runs of a spring action, one per node.
///
/// The same action can run several times, repeatedly and on several nodes at once, so every run
/// reads the initial value of its own node and gets its own curve.
@MainActor final class SpringAnimationRuns {
	
	// MARK: - Nested Types
	
	/// The curve of a run and the time of its latest frame.
	private struct Run {
		let curve: SpringCurve
		var elapsedTime: CGFloat
	}
	
	// MARK: - Stored Properties
	
	private let duration: TimeInterval
	private var runs: [ObjectIdentifier: Run] = [:]
	
	// MARK: - Life Cycle
	
	/// Creates the storage of the runs of an action with the given duration.
	///
	/// - Parameter duration: The duration of the action, in seconds.
	init(duration: TimeInterval) {
		self.duration = duration
	}
	
	// MARK: - Curves
	
	/// Returns the curve of the run of the action on the node at the given time.
	///
	/// A new run starts when the node has no run yet or when the time goes back,
	/// which happens when the action is run again or repeated. A run ends at the end of the action.
	///
	/// - Parameters:
	///   - node: The node that runs the action.
	///   - elapsedTime: The time since the start of the run, in seconds.
	///   - makeCurve: The closure that creates the curve of a new run, or returns `nil`
	///     if the node does not have the animated property.
	/// - Returns: The curve of the run, or `nil` if it cannot be created.
	func curve(
		for node: SKNode,
		at elapsedTime: CGFloat,
		makeCurve: () -> SpringCurve?
	) -> SpringCurve? {
		let key = ObjectIdentifier(node)
		var run: Run
		if let current = runs[key], elapsedTime >= current.elapsedTime {
			run = current
		} else if let curve = makeCurve() {
			run = Run(curve: curve, elapsedTime: elapsedTime)
		} else {
			runs[key] = nil
			return nil
		}
		run.elapsedTime = elapsedTime
		runs[key] = elapsedTime < CGFloat(duration) ? run : nil
		return run.curve
	}
	
}
