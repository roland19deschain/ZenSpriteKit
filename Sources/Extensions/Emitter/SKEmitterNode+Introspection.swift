import SpriteKit

public extension SKEmitterNode {
	
	/// The maximum lifetime of a particle, in seconds, taking the random range of the lifetime into account.
	var lifeTime: CGFloat {
		particleLifetime + particleLifetimeRange / 2
	}
	
	/// The time it takes the emitter to emit all particles and for the last particle to disappear, in seconds.
	///
	/// The value is `0` for an emitter that does not emit particles (its birth rate is `0`). For an endless emitter
	/// (`numParticlesToEmit` is `0`) the value is the lifetime of one particle.
	var duration: TimeInterval {
		guard particleBirthRate > 0 else {
			return 0
		}
		let emissionTime: CGFloat = CGFloat(numParticlesToEmit) / particleBirthRate
		return TimeInterval(emissionTime + lifeTime)
	}
	
}
