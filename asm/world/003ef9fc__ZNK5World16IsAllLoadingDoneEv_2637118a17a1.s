/* _ZNK5World16IsAllLoadingDoneEv
 * World::IsAllLoadingDone() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 903
 * Address: 0x003ef9fc  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 903
 * Status: analysis listing
 */

003ef9fc <_ZNK5World16IsAllLoadingDoneEv>:
  3ef9fc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3efa00:	ed2d8b02 	vstmdb	sp!, {d8}
  3efa04:	e5902018 	ldr	r2, [r0, #24]
  3efa08:	e59fa0ac 	ldr	sl, [pc, #172]	; 3efabc <_ZNK5World16IsAllLoadingDoneEv+0xc0>
  3efa0c:	e1a07000 	mov	r7, r0
  3efa10:	e3520000 	cmp	r2, #0	; 0x0
  3efa14:	e08fa00a 	add	sl, pc, sl
  3efa18:	0a000024 	beq	3efab0 <_ZNK5World16IsAllLoadingDoneEv+0xb4>
  3efa1c:	e3a04000 	mov	r4, #0	; 0x0
  3efa20:	e59f9098 	ldr	r9, [pc, #152]	; 3efac0 <_ZNK5World16IsAllLoadingDoneEv+0xc4>
  3efa24:	e1a05004 	mov	r5, r4
  3efa28:	e3a08f4f 	mov	r8, #316	; 0x13c
  3efa2c:	ed9f8a21 	flds	s16, [pc, #132]
  3efa30:	e597301c 	ldr	r3, [r7, #28]
  3efa34:	e2855001 	add	r5, r5, #1	; 0x1
  3efa38:	e0243498 	mla	r4, r8, r4, r3
  3efa3c:	e5943020 	ldr	r3, [r4, #32]
  3efa40:	e3530000 	cmp	r3, #0	; 0x0
  3efa44:	0a000016 	beq	3efaa4 <_ZNK5World16IsAllLoadingDoneEv+0xa8>
  3efa48:	e5d3625d 	ldrb	r6, [r3, #605]
  3efa4c:	ebfe5e68 	bl	3873f4 <__aeabi_uwrite8+0xdc4>
  3efa50:	e3560000 	cmp	r6, #0	; 0x0
  3efa54:	1a000002 	bne	3efa64 <_ZNK5World16IsAllLoadingDoneEv+0x68>
  3efa58:	e3a00000 	mov	r0, #0	; 0x0
  3efa5c:	ecbd8b02 	vldmia	sp!, {d8}
  3efa60:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3efa64:	ed947a46 	flds	s14, [r4, #280]
  3efa68:	edd47a49 	flds	s15, [r4, #292]
  3efa6c:	ee777a67 	fsubs	s15, s14, s15
  3efa70:	ed946a45 	flds	s12, [r4, #276]
  3efa74:	ed947a48 	flds	s14, [r4, #288]
  3efa78:	e79a3009 	ldr	r3, [sl, r9]
  3efa7c:	edd36a00 	flds	s13, [r3]
  3efa80:	ee677aa7 	fmuls	s15, s15, s15
  3efa84:	ee367a47 	fsubs	s14, s12, s14
  3efa88:	ee477a07 	fmacs	s15, s14, s14
  3efa8c:	ee777a88 	fadds	s15, s15, s16
  3efa90:	eef17ae7 	fsqrts	s15, s15
  3efa94:	eef46ae7 	fcmpes	s13, s15
  3efa98:	eef1fa10 	fmstat
  3efa9c:	daffffed 	ble	3efa58 <_ZNK5World16IsAllLoadingDoneEv+0x5c>
  3efaa0:	e5972018 	ldr	r2, [r7, #24]
  3efaa4:	e1550002 	cmp	r5, r2
  3efaa8:	e1a04005 	mov	r4, r5
  3efaac:	3affffdf 	bcc	3efa30 <_ZNK5World16IsAllLoadingDoneEv+0x34>
  3efab0:	e3a00001 	mov	r0, #1	; 0x1
  3efab4:	eaffffe8 	b	3efa5c <_ZNK5World16IsAllLoadingDoneEv+0x60>
  3efab8:	00000000 	.word	0x00000000
  3efabc:	00a95a90 	.word	0x00a95a90
  3efac0:	000027f8 	.word	0x000027f8
