/* _ZN10EnvZoneMgr5ResetEv
 * EnvZoneMgr::Reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34968
 * Address: 0x00489404  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34968
 * Status: analysis listing
 */

00489404 <_ZN10EnvZoneMgr5ResetEv>:
  489404:	e5902020 	ldr	r2, [r0, #32]
  489408:	e3a03000 	mov	r3, #0	; 0x0
  48940c:	e5803000 	str	r3, [r0]
  489410:	e5803004 	str	r3, [r0, #4]
  489414:	e5802024 	str	r2, [r0, #36]
  489418:	e12fff1e 	bx	lr
