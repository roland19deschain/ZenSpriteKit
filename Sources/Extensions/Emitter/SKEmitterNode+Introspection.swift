import SpriteKit

public extension SKEmitterNode {
	
	/// The maximum lifetime of a particle, in seconds, taking the random range of the lifetime into account.
	var lifeTime: CGFloat {
		particleLifetime + particleLifetimeRange / 2
	}
	
	/// The time it takes the emitter to emit all particles and for the last particle to disappear, in seconds.
	///
	/// The value is meaningful only for an emitter with a limited number of particles to emit.
	var duration: TimeInterval {
		TimeInterval(
			CGFloat(numParticlesToEmit) / particleBirthRate + lifeTime
		)
	}
	
}
