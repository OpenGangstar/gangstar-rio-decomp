/* _ZN15RayCastCallbackC1EP11LevelObjectff
 * RayCastCallback::RayCastCallback(LevelObject*, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26476
 * Address: 0x003d4ea4  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:RayCastCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26476
 * Status: analysis listing
 */

003d4ea4 <_ZN15RayCastCallbackC1EP11LevelObjectff>:
  3d4ea4:	eef77a00 	fconsts	s15, #112
  3d4ea8:	e5801004 	str	r1, [r0, #4]
  3d4eac:	e92d0030 	push	{r4, r5}
  3d4eb0:	e59f402c 	ldr	r4, [pc, #44]	; 3d4ee4 <_ZN15RayCastCallbackC1EP11LevelObjectff+0x40>
  3d4eb4:	e59f502c 	ldr	r5, [pc, #44]	; 3d4ee8 <_ZN15RayCastCallbackC1EP11LevelObjectff+0x44>
  3d4eb8:	e3a01000 	mov	r1, #0	; 0x0
  3d4ebc:	e08f4004 	add	r4, pc, r4
  3d4ec0:	e5801008 	str	r1, [r0, #8]
  3d4ec4:	e5802018 	str	r2, [r0, #24]
  3d4ec8:	e7945005 	ldr	r5, [r4, r5]
  3d4ecc:	e580301c 	str	r3, [r0, #28]
  3d4ed0:	e2855008 	add	r5, r5, #8	; 0x8
  3d4ed4:	e5805000 	str	r5, [r0]
  3d4ed8:	edc07a08 	fsts	s15, [r0, #32]
  3d4edc:	e8bd0030 	pop	{r4, r5}
  3d4ee0:	e12fff1e 	bx	lr
  3d4ee4:	00ab05e8 	.word	0x00ab05e8
  3d4ee8:	00002d6c 	.word	0x00002d6c
