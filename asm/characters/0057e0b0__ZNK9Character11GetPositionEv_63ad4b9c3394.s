/* _ZNK9Character11GetPositionEv
 * Character::GetPosition() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33960
 * Address: 0x0057e0b0  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 33960
 * Status: analysis listing
 */

0057e0b0 <_ZNK9Character11GetPositionEv>:
  57e0b0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  57e0b4:	ed2d8b02 	vstmdb	sp!, {d8}
  57e0b8:	e5913884 	ldr	r3, [r1, #2180]
  57e0bc:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  57e0c0:	e1a04001 	mov	r4, r1
  57e0c4:	e3530000 	cmp	r3, #0	; 0x0
  57e0c8:	e1a05000 	mov	r5, r0
  57e0cc:	0a000007 	beq	57e0f0 <_ZNK9Character11GetPositionEv+0x40>
  57e0d0:	e30028b8 	movw	r2, #2232	; 0x8b8
  57e0d4:	e3a08c01 	mov	r8, #256	; 0x100
  57e0d8:	e3a09000 	mov	r9, #0	; 0x0
  57e0dc:	e181a0d2 	ldrd	sl, [r1, r2]
  57e0e0:	e00a6008 	and	r6, sl, r8
  57e0e4:	e00b7009 	and	r7, fp, r9
  57e0e8:	e3560c01 	cmp	r6, #256	; 0x100
  57e0ec:	0a00000f 	beq	57e130 <_ZNK9Character11GetPositionEv+0x80>
  57e0f0:	e5943480 	ldr	r3, [r4, #1152]
  57e0f4:	e3530008 	cmp	r3, #8	; 0x8
  57e0f8:	0a000013 	beq	57e14c <_ZNK9Character11GetPositionEv+0x9c>
  57e0fc:	e1a01004 	mov	r1, r4
  57e100:	e28d0004 	add	r0, sp, #4	; 0x4
  57e104:	ebf93d50 	bl	3cd64c <_ZNK11LevelObject11GetPositionEv>
  57e108:	ed9d8a01 	flds	s16, [sp, #4]
  57e10c:	eddd8a02 	flds	s17, [sp, #8]
  57e110:	eddd7a03 	flds	s15, [sp, #12]
  57e114:	ed858a00 	fsts	s16, [r5]
  57e118:	edc58a01 	fsts	s17, [r5, #4]
  57e11c:	edc57a02 	fsts	s15, [r5, #8]
  57e120:	e1a00005 	mov	r0, r5
  57e124:	e28dd02c 	add	sp, sp, #44	; 0x2c
  57e128:	ecbd8b02 	vldmia	sp!, {d8}
  57e12c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  57e130:	e3570000 	cmp	r7, #0	; 0x0
  57e134:	1affffed 	bne	57e0f0 <_ZNK9Character11GetPositionEv+0x40>
  57e138:	e1a01003 	mov	r1, r3
  57e13c:	e5933000 	ldr	r3, [r3]
  57e140:	e1a0e00f 	mov	lr, pc
  57e144:	e593f06c 	ldr	pc, [r3, #108]
  57e148:	eafffff4 	b	57e120 <_ZNK9Character11GetPositionEv+0x70>
  57e14c:	e28d001c 	add	r0, sp, #28	; 0x1c
  57e150:	e5941430 	ldr	r1, [r4, #1072]
  57e154:	eb0469e1 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  57e158:	e1a01004 	mov	r1, r4
  57e15c:	e28d0010 	add	r0, sp, #16	; 0x10
  57e160:	ed9d8a07 	flds	s16, [sp, #28]
  57e164:	eddd8a08 	flds	s17, [sp, #32]
  57e168:	ebf93d37 	bl	3cd64c <_ZNK11LevelObject11GetPositionEv>
  57e16c:	eddd7a06 	flds	s15, [sp, #24]
  57e170:	eaffffe7 	b	57e114 <_ZNK9Character11GetPositionEv+0x64>
