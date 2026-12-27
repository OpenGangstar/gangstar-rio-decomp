/* _ZN9Character12setGuardZoneEN6glitch4core8vector3dIfEENS1_10quaternionE
 * Character::setGuardZone(glitch::core::vector3d<float>, glitch::core::quaternion)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11295
 * Address: 0x0057e78c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 11295
 * Status: analysis listing
 */

0057e78c <_ZN9Character12setGuardZoneEN6glitch4core8vector3dIfEENS1_10quaternionE>:
  57e78c:	e24dd008 	sub	sp, sp, #8	; 0x8
  57e790:	e92d4070 	push	{r4, r5, r6, lr}
  57e794:	e590c930 	ldr	ip, [r0, #2352]
  57e798:	e28d4010 	add	r4, sp, #16	; 0x10
  57e79c:	e1a05000 	mov	r5, r0
  57e7a0:	e1a0000c 	mov	r0, ip
  57e7a4:	e884000c 	stm	r4, {r2, r3}
  57e7a8:	e59c3000 	ldr	r3, [ip]
  57e7ac:	e1a0e00f 	mov	lr, pc
  57e7b0:	e593f07c 	ldr	pc, [r3, #124]
  57e7b4:	e5953930 	ldr	r3, [r5, #2352]
  57e7b8:	e1a01004 	mov	r1, r4
  57e7bc:	e1a00003 	mov	r0, r3
  57e7c0:	e5933000 	ldr	r3, [r3]
  57e7c4:	e1a0e00f 	mov	lr, pc
  57e7c8:	e593f084 	ldr	pc, [r3, #132]
  57e7cc:	e8bd4070 	pop	{r4, r5, r6, lr}
  57e7d0:	e28dd008 	add	sp, sp, #8	; 0x8
  57e7d4:	e12fff1e 	bx	lr
