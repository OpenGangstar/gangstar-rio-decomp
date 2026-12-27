/* _ZNK9Character14canMoveInCoverEb
 * Character::canMoveInCover(bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31622
 * Address: 0x0056cabc  Size: 0x13c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 31622
 * Status: analysis listing
 */

0056cabc <_ZNK9Character14canMoveInCoverEb>:
  56cabc:	e2803e57 	add	r3, r0, #1392	; 0x570
  56cac0:	eddf4a4a 	flds	s9, [pc, #296]
  56cac4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  56cac8:	e2833008 	add	r3, r3, #8	; 0x8
  56cacc:	ed935a00 	flds	s10, [r3]
  56cad0:	eef15a45 	fnegs	s11, s10
  56cad4:	e2803e57 	add	r3, r0, #1392	; 0x570
  56cad8:	e2833004 	add	r3, r3, #4	; 0x4
  56cadc:	edd36a00 	flds	s13, [r3]
  56cae0:	e5903880 	ldr	r3, [r0, #2176]
  56cae4:	e24dd028 	sub	sp, sp, #40	; 0x28
  56cae8:	e1a04000 	mov	r4, r0
  56caec:	e3510000 	cmp	r1, #0	; 0x0
  56caf0:	ee254aa4 	fmuls	s8, s11, s9
  56caf4:	e283200c 	add	r2, r3, #12	; 0xc
  56caf8:	e28d500c 	add	r5, sp, #12	; 0xc
  56cafc:	e8920003 	ldm	r2, {r0, r1}
  56cb00:	e8850003 	stm	r5, {r0, r1}
  56cb04:	ed936a04 	flds	s12, [r3, #16]
  56cb08:	ed937a03 	flds	s14, [r3, #12]
  56cb0c:	ee663aa4 	fmuls	s7, s13, s9
  56cb10:	eef67a00 	fconsts	s15, #96
  56cb14:	ee634aa7 	fmuls	s9, s7, s15
  56cb18:	ee067ae7 	fnmacs	s14, s13, s15
  56cb1c:	ee056a67 	fnmacs	s12, s10, s15
  56cb20:	ee647a27 	fmuls	s15, s8, s15
  56cb24:	0a000026 	beq	56cbc4 <_ZNK9Character14canMoveInCoverEb+0x108>
  56cb28:	ee366a64 	fsubs	s12, s12, s9
  56cb2c:	ed9d5a03 	flds	s10, [sp, #12]
  56cb30:	ed8d6a06 	fsts	s12, [sp, #24]
  56cb34:	ee755a65 	fsubs	s11, s10, s11
  56cb38:	ed9d6a04 	flds	s12, [sp, #16]
  56cb3c:	ee377a67 	fsubs	s14, s14, s15
  56cb40:	edcd5a03 	fsts	s11, [sp, #12]
  56cb44:	ee766a66 	fsubs	s13, s12, s13
  56cb48:	ed8d7a05 	fsts	s14, [sp, #20]
  56cb4c:	edcd6a04 	fsts	s13, [sp, #16]
  56cb50:	e5d4c554 	ldrb	ip, [r4, #1364]
  56cb54:	e1a03005 	mov	r3, r5
  56cb58:	e59405ac 	ldr	r0, [r4, #1452]
  56cb5c:	e28d1024 	add	r1, sp, #36	; 0x24
  56cb60:	e28d201c 	add	r2, sp, #28	; 0x1c
  56cb64:	e3a06000 	mov	r6, #0	; 0x0
  56cb68:	e58dc000 	str	ip, [sp]
  56cb6c:	e58d6004 	str	r6, [sp, #4]
  56cb70:	ebffff66 	bl	56c910 <_ZN9Character13getCoverPointEP9b2FixtureRfR6b2Vec2R9b2Segmentbb>
  56cb74:	e5d43738 	ldrb	r3, [r4, #1848]
  56cb78:	e1530006 	cmp	r3, r6
  56cb7c:	e1a08000 	mov	r8, r0
  56cb80:	0a00000b 	beq	56cbb4 <_ZNK9Character14canMoveInCoverEb+0xf8>
  56cb84:	e3e07000 	mvn	r7, #0	; 0x0
  56cb88:	e59405ac 	ldr	r0, [r4, #1452]
  56cb8c:	e1a01007 	mov	r1, r7
  56cb90:	ebf915cf 	bl	3b22d4 <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE>
  56cb94:	e1580007 	cmp	r8, r7
  56cb98:	17cf7416 	bfine	r7, r6, #8, #8
  56cb9c:	eddf7a14 	flds	s15, [pc, #80]
  56cba0:	e895000f 	ldm	r5, {r0, r1, r2, r3}
  56cba4:	edcd7a00 	fsts	s15, [sp]
  56cba8:	17d77816 	bfine	r7, r6, #16, #8
  56cbac:	e58d7004 	str	r7, [sp, #4]
  56cbb0:	ebf919c8 	bl	3b32d8 <_ZN9GS3DStuff11drawSegmentE9b2SegmentfN6glitch5video6SColorE>
  56cbb4:	e2980001 	adds	r0, r8, #1	; 0x1
  56cbb8:	13a00001 	movne	r0, #1	; 0x1
  56cbbc:	e28dd028 	add	sp, sp, #40	; 0x28
  56cbc0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  56cbc4:	ee366a24 	fadds	s12, s12, s9
  56cbc8:	ed9d5a03 	flds	s10, [sp, #12]
  56cbcc:	ed8d6a06 	fsts	s12, [sp, #24]
  56cbd0:	ee755a85 	fadds	s11, s11, s10
  56cbd4:	ed9d6a04 	flds	s12, [sp, #16]
  56cbd8:	ee377a27 	fadds	s14, s14, s15
  56cbdc:	edcd5a03 	fsts	s11, [sp, #12]
  56cbe0:	ee766a26 	fadds	s13, s12, s13
  56cbe4:	ed8d7a05 	fsts	s14, [sp, #20]
  56cbe8:	edcd6a04 	fsts	s13, [sp, #16]
  56cbec:	eaffffd7 	b	56cb50 <_ZNK9Character14canMoveInCoverEb+0x94>
  56cbf0:	3f8020c5 	.word	0x3f8020c5
  56cbf4:	43c80000 	.word	0x43c80000
