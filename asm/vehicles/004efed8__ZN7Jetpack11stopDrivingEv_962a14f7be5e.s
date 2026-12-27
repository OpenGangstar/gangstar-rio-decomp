/* _ZN7Jetpack11stopDrivingEv
 * Jetpack::stopDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29032
 * Address: 0x004efed8  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 29032
 * Status: analysis listing
 */

004efed8 <_ZN7Jetpack11stopDrivingEv>:
  4efed8:	e92d4010 	push	{r4, lr}
  4efedc:	e1a04000 	mov	r4, r0
  4efee0:	e5903000 	ldr	r3, [r0]
  4efee4:	e1a0e00f 	mov	lr, pc
  4efee8:	e593f0c4 	ldr	pc, [r3, #196]
  4efeec:	e1a00004 	mov	r0, r4
  4efef0:	eb04c09c 	bl	620168 <_ZN7Vehicle11stopDrivingEv>
  4efef4:	e3e03000 	mvn	r3, #0	; 0x0
  4efef8:	e3a01000 	mov	r1, #0	; 0x0
  4efefc:	e584387c 	str	r3, [r4, #2172]
  4eff00:	e1a00004 	mov	r0, r4
  4eff04:	ebfff587 	bl	4ed528 <_ZN7Jetpack12setSmokeAnimEb>
  4eff08:	e1a00004 	mov	r0, r4
  4eff0c:	e3a01000 	mov	r1, #0	; 0x0
  4eff10:	ebfff536 	bl	4ed3f0 <_ZN7Jetpack11setIdleAnimEb>
  4eff14:	e1a00004 	mov	r0, r4
  4eff18:	e3a01000 	mov	r1, #0	; 0x0
  4eff1c:	ebfff4de 	bl	4ed29c <_ZN7Jetpack12setBoostAnimEb>
  4eff20:	e5d434f4 	ldrb	r3, [r4, #1268]
  4eff24:	e3530000 	cmp	r3, #0	; 0x0
  4eff28:	18bd8010 	popne	{r4, pc}
  4eff2c:	e1a00004 	mov	r0, r4
  4eff30:	e3a01001 	mov	r1, #1	; 0x1
  4eff34:	e8bd4010 	pop	{r4, lr}
  4eff38:	ea000351 	b	4f0c84 <_ZN7Jetpack16togglePickupModeEb>
