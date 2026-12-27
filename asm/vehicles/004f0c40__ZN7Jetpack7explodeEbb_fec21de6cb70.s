/* _ZN7Jetpack7explodeEbb
 * Jetpack::explode(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14063
 * Address: 0x004f0c40  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 14063
 * Status: analysis listing
 */

004f0c40 <_ZN7Jetpack7explodeEbb>:
  4f0c40:	e92d4010 	push	{r4, lr}
  4f0c44:	e1a04000 	mov	r4, r0
  4f0c48:	eb04dde8 	bl	6283f0 <_ZN7Vehicle7explodeEbb>
  4f0c4c:	e1a00004 	mov	r0, r4
  4f0c50:	e3a01001 	mov	r1, #1	; 0x1
  4f0c54:	e5943000 	ldr	r3, [r4]
  4f0c58:	e1a0e00f 	mov	lr, pc
  4f0c5c:	e593f0dc 	ldr	pc, [r3, #220]
  4f0c60:	e5940184 	ldr	r0, [r4, #388]
  4f0c64:	e3a01000 	mov	r1, #0	; 0x0
  4f0c68:	eb11e5f9 	bl	96a454 <_ZN6b2Body9SetActiveEb>
  4f0c6c:	e5943008 	ldr	r3, [r4, #8]
  4f0c70:	e3a02001 	mov	r2, #1	; 0x1
  4f0c74:	e5c4291c 	strb	r2, [r4, #2332]
  4f0c78:	e3833a01 	orr	r3, r3, #4096	; 0x1000
  4f0c7c:	e5843008 	str	r3, [r4, #8]
  4f0c80:	e8bd8010 	pop	{r4, pc}
