/* _ZNK7Vehicle21canPlayNPCEngineSoundEv
 * Vehicle::canPlayNPCEngineSound() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24150
 * Address: 0x006204f0  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 24150
 * Status: analysis listing
 */

006204f0 <_ZNK7Vehicle21canPlayNPCEngineSoundEv>:
  6204f0:	e59037d0 	ldr	r3, [r0, #2000]
  6204f4:	e59f2038 	ldr	r2, [pc, #56]	; 620534 <_ZNK7Vehicle21canPlayNPCEngineSoundEv+0x44>
  6204f8:	e3530000 	cmp	r3, #0	; 0x0
  6204fc:	e79f2002 	ldr	r2, [pc, r2]
  620500:	d3a03000 	movle	r3, #0	; 0x0
  620504:	c59037dc 	ldrgt	r3, [r0, #2012]
  620508:	e5922000 	ldr	r2, [r2]
  62050c:	c5933000 	ldrgt	r3, [r3]
  620510:	e1520003 	cmp	r2, r3
  620514:	13a00001 	movne	r0, #1	; 0x1
  620518:	112fff1e 	bxne	lr
  62051c:	e59f3014 	ldr	r3, [pc, #20]	; 620538 <_ZNK7Vehicle21canPlayNPCEngineSoundEv+0x48>
  620520:	e79f0003 	ldr	r0, [pc, r3]
  620524:	e3500003 	cmp	r0, #3	; 0x3
  620528:	c3a00000 	movgt	r0, #0	; 0x0
  62052c:	d3a00001 	movle	r0, #1	; 0x1
  620530:	e12fff1e 	bx	lr
  620534:	008686f0 	.word	0x008686f0
  620538:	00a10b7c 	.word	0x00a10b7c
