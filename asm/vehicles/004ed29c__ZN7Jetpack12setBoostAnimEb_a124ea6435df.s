/* _ZN7Jetpack12setBoostAnimEb
 * Jetpack::setBoostAnim(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30731
 * Address: 0x004ed29c  Size: 0x154
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 30731
 * Status: analysis listing
 */

004ed29c <_ZN7Jetpack12setBoostAnimEb>:
  4ed29c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4ed2a0:	ed2d8b02 	vstmdb	sp!, {d8}
  4ed2a4:	eeb68a00 	fconsts	s16, #96
  4ed2a8:	e59f8134 	ldr	r8, [pc, #308]	; 4ed3e4 <_ZN7Jetpack12setBoostAnimEb+0x148>
  4ed2ac:	e1a07000 	mov	r7, r0
  4ed2b0:	e59fa130 	ldr	sl, [pc, #304]	; 4ed3e8 <_ZN7Jetpack12setBoostAnimEb+0x14c>
  4ed2b4:	e1a06001 	mov	r6, r1
  4ed2b8:	e59f912c 	ldr	r9, [pc, #300]	; 4ed3ec <_ZN7Jetpack12setBoostAnimEb+0x150>
  4ed2bc:	e08f8008 	add	r8, pc, r8
  4ed2c0:	e59048b4 	ldr	r4, [r0, #2228]
  4ed2c4:	e08fa00a 	add	sl, pc, sl
  4ed2c8:	e08f9009 	add	r9, pc, r9
  4ed2cc:	e59738b8 	ldr	r3, [r7, #2232]
  4ed2d0:	e3a01001 	mov	r1, #1	; 0x1
  4ed2d4:	e1530004 	cmp	r3, r4
  4ed2d8:	0a000029 	beq	4ed384 <_ZN7Jetpack12setBoostAnimEb+0xe8>
  4ed2dc:	e5943000 	ldr	r3, [r4]
  4ed2e0:	e1a00003 	mov	r0, r3
  4ed2e4:	e5933000 	ldr	r3, [r3]
  4ed2e8:	e1a0e00f 	mov	lr, pc
  4ed2ec:	e593f054 	ldr	pc, [r3, #84]
  4ed2f0:	e4940004 	ldr	r0, [r4], #4
  4ed2f4:	eb06ace4 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4ed2f8:	e5905000 	ldr	r5, [r0]
  4ed2fc:	e5953008 	ldr	r3, [r5, #8]
  4ed300:	e3530000 	cmp	r3, #0	; 0x0
  4ed304:	0a00002f 	beq	4ed3c8 <_ZN7Jetpack12setBoostAnimEb+0x12c>
  4ed308:	e1a00003 	mov	r0, r3
  4ed30c:	e5933000 	ldr	r3, [r3]
  4ed310:	e1a0e00f 	mov	lr, pc
  4ed314:	e593f044 	ldr	pc, [r3, #68]
  4ed318:	e5905000 	ldr	r5, [r0]
  4ed31c:	e2550000 	subs	r0, r5, #0	; 0x0
  4ed320:	0affffe9 	beq	4ed2cc <_ZN7Jetpack12setBoostAnimEb+0x30>
  4ed324:	e3560000 	cmp	r6, #0	; 0x0
  4ed328:	0a000017 	beq	4ed38c <_ZN7Jetpack12setBoostAnimEb+0xf0>
  4ed32c:	ed957a04 	flds	s14, [r5, #16]
  4ed330:	edd57a05 	flds	s15, [r5, #20]
  4ed334:	ee777a27 	fadds	s15, s14, s15
  4ed338:	e5953000 	ldr	r3, [r5]
  4ed33c:	ee277a88 	fmuls	s14, s15, s16
  4ed340:	ee171a10 	fmrs	r1, s14
  4ed344:	e1a0e00f 	mov	lr, pc
  4ed348:	e593f010 	ldr	pc, [r3, #16]
  4ed34c:	e1a00005 	mov	r0, r5
  4ed350:	e5953000 	ldr	r3, [r5]
  4ed354:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4ed358:	e1a0e00f 	mov	lr, pc
  4ed35c:	e593f04c 	ldr	pc, [r3, #76]
  4ed360:	e5953000 	ldr	r3, [r5]
  4ed364:	e3a01001 	mov	r1, #1	; 0x1
  4ed368:	e1a00005 	mov	r0, r5
  4ed36c:	e1a0e00f 	mov	lr, pc
  4ed370:	e593f044 	ldr	pc, [r3, #68]
  4ed374:	e59738b8 	ldr	r3, [r7, #2232]
  4ed378:	e3a01001 	mov	r1, #1	; 0x1
  4ed37c:	e1530004 	cmp	r3, r4
  4ed380:	1affffd5 	bne	4ed2dc <_ZN7Jetpack12setBoostAnimEb+0x40>
  4ed384:	ecbd8b02 	vldmia	sp!, {d8}
  4ed388:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4ed38c:	e5951010 	ldr	r1, [r5, #16]
  4ed390:	e5953000 	ldr	r3, [r5]
  4ed394:	e1a0e00f 	mov	lr, pc
  4ed398:	e593f010 	ldr	pc, [r3, #16]
  4ed39c:	e1a00005 	mov	r0, r5
  4ed3a0:	e5953000 	ldr	r3, [r5]
  4ed3a4:	e3a01000 	mov	r1, #0	; 0x0
  4ed3a8:	e1a0e00f 	mov	lr, pc
  4ed3ac:	e593f04c 	ldr	pc, [r3, #76]
  4ed3b0:	e1a00005 	mov	r0, r5
  4ed3b4:	e5953000 	ldr	r3, [r5]
  4ed3b8:	e1a01006 	mov	r1, r6
  4ed3bc:	e1a0e00f 	mov	lr, pc
  4ed3c0:	e593f044 	ldr	pc, [r3, #68]
  4ed3c4:	eaffffc0 	b	4ed2cc <_ZN7Jetpack12setBoostAnimEb+0x30>
  4ed3c8:	e1a03009 	mov	r3, r9
  4ed3cc:	e1a0200a 	mov	r2, sl
  4ed3d0:	e3a010a6 	mov	r1, #166	; 0xa6
  4ed3d4:	e1a00008 	mov	r0, r8
  4ed3d8:	ebfa0fe8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ed3dc:	e5953008 	ldr	r3, [r5, #8]
  4ed3e0:	eaffffc8 	b	4ed308 <_ZN7Jetpack12setBoostAnimEb+0x6c>
  4ed3e4:	0083cad8 	.word	0x0083cad8
  4ed3e8:	008579bc 	.word	0x008579bc
  4ed3ec:	0083cb08 	.word	0x0083cb08
