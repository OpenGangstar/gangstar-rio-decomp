/* _ZN15RayCastCallbackC2EP11LevelObjectff
 * RayCastCallback::RayCastCallback(LevelObject*, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1469
 * Address: 0x003d4e5c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:RayCastCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1469
 * Status: analysis listing
 */

003d4e5c <_ZN15RayCastCallbackC2EP11LevelObjectff>:
  3d4e5c:	eef77a00 	fconsts	s15, #112
  3d4e60:	e5801004 	str	r1, [r0, #4]
  3d4e64:	e92d0030 	push	{r4, r5}
  3d4e68:	e59f402c 	ldr	r4, [pc, #44]	; 3d4e9c <_ZN15RayCastCallbackC2EP11LevelObjectff+0x40>
  3d4e6c:	e59f502c 	ldr	r5, [pc, #44]	; 3d4ea0 <_ZN15RayCastCallbackC2EP11LevelObjectff+0x44>
  3d4e70:	e3a01000 	mov	r1, #0	; 0x0
  3d4e74:	e08f4004 	add	r4, pc, r4
  3d4e78:	e5801008 	str	r1, [r0, #8]
  3d4e7c:	e5802018 	str	r2, [r0, #24]
  3d4e80:	e7945005 	ldr	r5, [r4, r5]
  3d4e84:	e580301c 	str	r3, [r0, #28]
  3d4e88:	e2855008 	add	r5, r5, #8	; 0x8
  3d4e8c:	e5805000 	str	r5, [r0]
  3d4e90:	edc07a08 	fsts	s15, [r0, #32]
  3d4e94:	e8bd0030 	pop	{r4, r5}
  3d4e98:	e12fff1e 	bx	lr
  3d4e9c:	00ab0630 	.word	0x00ab0630
  3d4ea0:	00002d6c 	.word	0x00002d6c
