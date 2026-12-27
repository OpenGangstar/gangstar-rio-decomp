/* _ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE
 * LevelObject::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27272
 * Address: 0x003cd688  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 27272
 * Status: analysis listing
 */

003cd688 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE>:
  3cd688:	e92d4010 	push	{r4, lr}
  3cd68c:	e5903024 	ldr	r3, [r0, #36]
  3cd690:	e1a04000 	mov	r4, r0
  3cd694:	e3530000 	cmp	r3, #0	; 0x0
  3cd698:	08bd8010 	popeq	{r4, pc}
  3cd69c:	e1a00003 	mov	r0, r3
  3cd6a0:	e5933000 	ldr	r3, [r3]
  3cd6a4:	e1a0e00f 	mov	lr, pc
  3cd6a8:	e593f0a8 	ldr	pc, [r3, #168]
  3cd6ac:	e5940024 	ldr	r0, [r4, #36]
  3cd6b0:	e3500000 	cmp	r0, #0	; 0x0
  3cd6b4:	0a000002 	beq	3cd6c4 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE+0x3c>
  3cd6b8:	e3a01000 	mov	r1, #0	; 0x0
  3cd6bc:	e8bd4010 	pop	{r4, lr}
  3cd6c0:	ea0b2d8e 	b	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  3cd6c4:	e59f0020 	ldr	r0, [pc, #32]	; 3cd6ec <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE+0x64>
  3cd6c8:	e3a010a6 	mov	r1, #166	; 0xa6
  3cd6cc:	e59f201c 	ldr	r2, [pc, #28]	; 3cd6f0 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE+0x68>
  3cd6d0:	e59f301c 	ldr	r3, [pc, #28]	; 3cd6f4 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE+0x6c>
  3cd6d4:	e08f0000 	add	r0, pc, r0
  3cd6d8:	e08f2002 	add	r2, pc, r2
  3cd6dc:	e08f3003 	add	r3, pc, r3
  3cd6e0:	ebfe8f26 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cd6e4:	e5940024 	ldr	r0, [r4, #36]
  3cd6e8:	eafffff2 	b	3cd6b8 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE+0x30>
  3cd6ec:	0095c6c0 	.word	0x0095c6c0
  3cd6f0:	00961728 	.word	0x00961728
  3cd6f4:	0095c6f4 	.word	0x0095c6f4
