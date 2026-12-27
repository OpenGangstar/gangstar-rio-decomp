/* _ZN9Character14debugSweetSpotEv
 * Character::debugSweetSpot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16058
 * Address: 0x00590974  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 16058
 * Status: analysis listing
 */

00590974 <_ZN9Character14debugSweetSpotEv>:
  590974:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  590978:	ed2d8b02 	vstmdb	sp!, {d8}
  59097c:	e1a04000 	mov	r4, r0
  590980:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  590984:	e1a01000 	mov	r1, r0
  590988:	e28d7004 	add	r7, sp, #4	; 0x4
  59098c:	e5943000 	ldr	r3, [r4]
  590990:	e1a00007 	mov	r0, r7
  590994:	eef78a00 	fconsts	s17, #112
  590998:	e1a0e00f 	mov	lr, pc
  59099c:	e593f06c 	ldr	pc, [r3, #108]
  5909a0:	e594389c 	ldr	r3, [r4, #2204]
  5909a4:	ee073a10 	fmsr	s14, r3
  5909a8:	e5943894 	ldr	r3, [r4, #2196]
  5909ac:	ee073a90 	fmsr	s15, r3
  5909b0:	e2843ea3 	add	r3, r4, #2608	; 0xa30
  5909b4:	e283300c 	add	r3, r3, #12	; 0xc
  5909b8:	ed938a00 	flds	s16, [r3]
  5909bc:	e1a00004 	mov	r0, r4
  5909c0:	e5943000 	ldr	r3, [r4]
  5909c4:	e3a06000 	mov	r6, #0	; 0x0
  5909c8:	e3e05000 	mvn	r5, #0	; 0x0
  5909cc:	eeb87ac7 	fsitos	s14, s14
  5909d0:	eef87ae7 	fsitos	s15, s15
  5909d4:	eec77a27 	fdivs	s15, s14, s15
  5909d8:	ed9d7a03 	flds	s14, [sp, #12]
  5909dc:	ee787ae7 	fsubs	s15, s17, s15
  5909e0:	ee088a27 	fmacs	s16, s16, s15
  5909e4:	eddf7a35 	flds	s15, [pc, #212]
  5909e8:	ee777a27 	fadds	s15, s14, s15
  5909ec:	eeb48a68 	fcmps	s16, s17
  5909f0:	edcd7a03 	fsts	s15, [sp, #12]
  5909f4:	eef1fa10 	fmstat
  5909f8:	ceb08a68 	fcpysgt	s16, s17
  5909fc:	e1a0e00f 	mov	lr, pc
  590a00:	e593f164 	ldr	pc, [r3, #356]
  590a04:	ebfae4d0 	bl	449d4c <_ZNK6Weapon8getRangeEv>
  590a08:	e3a02f5a 	mov	r2, #360	; 0x168
  590a0c:	e28d3014 	add	r3, sp, #20	; 0x14
  590a10:	e5cd6014 	strb	r6, [sp, #20]
  590a14:	e5cd5015 	strb	r5, [sp, #21]
  590a18:	e5cd6016 	strb	r6, [sp, #22]
  590a1c:	e5cd5017 	strb	r5, [sp, #23]
  590a20:	ee070a10 	fmsr	s14, r0
  590a24:	eef87ac7 	fsitos	s15, s14
  590a28:	e1a00007 	mov	r0, r7
  590a2c:	ee277a88 	fmuls	s14, s15, s16
  590a30:	ee171a10 	fmrs	r1, s14
  590a34:	ebf88940 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  590a38:	e594389c 	ldr	r3, [r4, #2204]
  590a3c:	ee073a10 	fmsr	s14, r3
  590a40:	e5943894 	ldr	r3, [r4, #2196]
  590a44:	eeb87ac7 	fsitos	s14, s14
  590a48:	ee073a90 	fmsr	s15, r3
  590a4c:	e2843d29 	add	r3, r4, #2624	; 0xa40
  590a50:	ed938a00 	flds	s16, [r3]
  590a54:	e1a00004 	mov	r0, r4
  590a58:	e5943000 	ldr	r3, [r4]
  590a5c:	eef87ae7 	fsitos	s15, s15
  590a60:	eec77a27 	fdivs	s15, s14, s15
  590a64:	ee787ae7 	fsubs	s15, s17, s15
  590a68:	ee088a27 	fmacs	s16, s16, s15
  590a6c:	eeb48a68 	fcmps	s16, s17
  590a70:	eef1fa10 	fmstat
  590a74:	ceb08a68 	fcpysgt	s16, s17
  590a78:	e1a0e00f 	mov	lr, pc
  590a7c:	e593f164 	ldr	pc, [r3, #356]
  590a80:	ebfae4b1 	bl	449d4c <_ZNK6Weapon8getRangeEv>
  590a84:	e3a02f5a 	mov	r2, #360	; 0x168
  590a88:	e28d3010 	add	r3, sp, #16	; 0x10
  590a8c:	e5cd6011 	strb	r6, [sp, #17]
  590a90:	e5cd5013 	strb	r5, [sp, #19]
  590a94:	e5cd6010 	strb	r6, [sp, #16]
  590a98:	e5cd5012 	strb	r5, [sp, #18]
  590a9c:	ee070a10 	fmsr	s14, r0
  590aa0:	eef87ac7 	fsitos	s15, s14
  590aa4:	e1a00007 	mov	r0, r7
  590aa8:	ee277a88 	fmuls	s14, s15, s16
  590aac:	ee171a10 	fmrs	r1, s14
  590ab0:	ebf88921 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  590ab4:	e28dd01c 	add	sp, sp, #28	; 0x1c
  590ab8:	ecbd8b02 	vldmia	sp!, {d8}
  590abc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  590ac0:	42c80000 	.word	0x42c80000
