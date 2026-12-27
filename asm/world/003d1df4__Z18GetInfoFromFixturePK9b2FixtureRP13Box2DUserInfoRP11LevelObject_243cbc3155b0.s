/* _Z18GetInfoFromFixturePK9b2FixtureRP13Box2DUserInfoRP11LevelObject
 * GetInfoFromFixture(b2Fixture const*, Box2DUserInfo*&, LevelObject*&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9782
 * Address: 0x003d1df4  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GetInfoFromFixture
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9782
 * Status: analysis listing
 */

003d1df4 <_Z18GetInfoFromFixturePK9b2FixtureRP13Box2DUserInfoRP11LevelObject>:
  3d1df4:	e5903020 	ldr	r3, [r0, #32]
  3d1df8:	e59330a4 	ldr	r3, [r3, #164]
  3d1dfc:	e3530000 	cmp	r3, #0	; 0x0
  3d1e00:	e5813000 	str	r3, [r1]
  3d1e04:	15933000 	ldrne	r3, [r3]
  3d1e08:	e5823000 	str	r3, [r2]
  3d1e0c:	e12fff1e 	bx	lr
