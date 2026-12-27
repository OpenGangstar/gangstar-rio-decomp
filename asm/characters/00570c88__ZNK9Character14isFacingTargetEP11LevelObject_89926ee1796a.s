/* _ZNK9Character14isFacingTargetEP11LevelObject
 * Character::isFacingTarget(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8207
 * Address: 0x00570c88  Size: 0x1a8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 8207
 * Status: analysis listing
 */

00570c88 <_ZNK9Character14isFacingTargetEP11LevelObject>:
  570c88:	e92d4010 	push	{r4, lr}
  570c8c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  570c90:	e591204c 	ldr	r2, [r1, #76]
  570c94:	eddf7a62 	flds	s15, [pc, #392]
  570c98:	e24dd028 	sub	sp, sp, #40	; 0x28
  570c9c:	e1a04000 	mov	r4, r0
  570ca0:	e5913000 	ldr	r3, [r1]
  570ca4:	e28d001c 	add	r0, sp, #28	; 0x1c
  570ca8:	e5d22020 	ldrb	r2, [r2, #32]
  570cac:	eddf9a5d 	flds	s19, [pc, #372]
  570cb0:	ed9f9a5d 	flds	s18, [pc, #372]
  570cb4:	e3520000 	cmp	r2, #0	; 0x0
  570cb8:	0ef09a67 	fcpyseq	s19, s15
  570cbc:	e1a0e00f 	mov	lr, pc
  570cc0:	e593f06c 	ldr	pc, [r3, #108]
  570cc4:	e5943000 	ldr	r3, [r4]
  570cc8:	e28d0010 	add	r0, sp, #16	; 0x10
  570ccc:	e1a01004 	mov	r1, r4
  570cd0:	e1a0e00f 	mov	lr, pc
  570cd4:	e593f06c 	ldr	pc, [r3, #108]
  570cd8:	eddd7a05 	flds	s15, [sp, #20]
  570cdc:	ed9d8a08 	flds	s16, [sp, #32]
  570ce0:	ee388a67 	fsubs	s16, s16, s15
  570ce4:	ed9d7a04 	flds	s14, [sp, #16]
  570ce8:	eddd8a07 	flds	s17, [sp, #28]
  570cec:	ee687a08 	fmuls	s15, s16, s16
  570cf0:	ee788ac7 	fsubs	s17, s17, s14
  570cf4:	ee487aa8 	fmacs	s15, s17, s17
  570cf8:	ee777a89 	fadds	s15, s15, s18
  570cfc:	eef47a49 	fcmps	s15, s18
  570d00:	eef1fa10 	fmstat
  570d04:	1a00001a 	bne	570d74 <_ZNK9Character14isFacingTargetEP11LevelObject+0xec>
  570d08:	e1a01004 	mov	r1, r4
  570d0c:	e5943000 	ldr	r3, [r4]
  570d10:	e28d0004 	add	r0, sp, #4	; 0x4
  570d14:	e1a0e00f 	mov	lr, pc
  570d18:	e593f078 	ldr	pc, [r3, #120]
  570d1c:	eddd7a02 	flds	s15, [sp, #8]
  570d20:	ee676aa7 	fmuls	s13, s15, s15
  570d24:	ed9d7a01 	flds	s14, [sp, #4]
  570d28:	ed9f6a3f 	flds	s12, [pc, #252]
  570d2c:	ed8d6a03 	fsts	s12, [sp, #12]
  570d30:	ee476a07 	fmacs	s13, s14, s14
  570d34:	ee766a86 	fadds	s13, s13, s12
  570d38:	eef46a46 	fcmps	s13, s12
  570d3c:	eef05a47 	fcpys	s11, s14
  570d40:	eef1fa10 	fmstat
  570d44:	eeb05a67 	fcpys	s10, s15
  570d48:	1a000014 	bne	570da0 <_ZNK9Character14isFacingTargetEP11LevelObject+0x118>
  570d4c:	ee657a08 	fmuls	s15, s10, s16
  570d50:	ee457aa8 	fmacs	s15, s11, s17
  570d54:	ee467a09 	fmacs	s15, s12, s18
  570d58:	eef49ae7 	fcmpes	s19, s15
  570d5c:	eef1fa10 	fmstat
  570d60:	53a00000 	movpl	r0, #0	; 0x0
  570d64:	43a00001 	movmi	r0, #1	; 0x1
  570d68:	e28dd028 	add	sp, sp, #40	; 0x28
  570d6c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  570d70:	e8bd8010 	pop	{r4, pc}
  570d74:	eeb17ae7 	fsqrts	s14, s15
  570d78:	eeb47a47 	fcmps	s14, s14
  570d7c:	eef1fa10 	fmstat
  570d80:	1a00001d 	bne	570dfc <_ZNK9Character14isFacingTargetEP11LevelObject+0x174>
  570d84:	eef77a00 	fconsts	s15, #112
  570d88:	eec77a87 	fdivs	s15, s15, s14
  570d8c:	ed9f7a26 	flds	s14, [pc, #152]
  570d90:	ee688aa7 	fmuls	s17, s17, s15
  570d94:	ee279a87 	fmuls	s18, s15, s14
  570d98:	ee288a27 	fmuls	s16, s16, s15
  570d9c:	eaffffd9 	b	570d08 <_ZNK9Character14isFacingTargetEP11LevelObject+0x80>
  570da0:	eeb16ae6 	fsqrts	s12, s13
  570da4:	eeb46a46 	fcmps	s12, s12
  570da8:	eef1fa10 	fmstat
  570dac:	1a000006 	bne	570dcc <_ZNK9Character14isFacingTargetEP11LevelObject+0x144>
  570db0:	eef76a00 	fconsts	s13, #112
  570db4:	eec66a86 	fdivs	s13, s13, s12
  570db8:	ed9d6a03 	flds	s12, [sp, #12]
  570dbc:	ee665a87 	fmuls	s11, s13, s14
  570dc0:	ee266a86 	fmuls	s12, s13, s12
  570dc4:	ee265aa7 	fmuls	s10, s13, s15
  570dc8:	eaffffdf 	b	570d4c <_ZNK9Character14isFacingTargetEP11LevelObject+0xc4>
  570dcc:	ee160a90 	fmrs	r0, s13
  570dd0:	ebf7fe94 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  570dd4:	eef76a00 	fconsts	s13, #112
  570dd8:	ed9d7a01 	flds	s14, [sp, #4]
  570ddc:	eddd7a02 	flds	s15, [sp, #8]
  570de0:	ee060a10 	fmsr	s12, r0
  570de4:	eec66a86 	fdivs	s13, s13, s12
  570de8:	ed9d6a03 	flds	s12, [sp, #12]
  570dec:	ee665a87 	fmuls	s11, s13, s14
  570df0:	ee266a86 	fmuls	s12, s13, s12
  570df4:	ee265aa7 	fmuls	s10, s13, s15
  570df8:	eaffffd3 	b	570d4c <_ZNK9Character14isFacingTargetEP11LevelObject+0xc4>
  570dfc:	ee170a90 	fmrs	r0, s15
  570e00:	ebf7fe88 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  570e04:	eef77a00 	fconsts	s15, #112
  570e08:	ee070a10 	fmsr	s14, r0
  570e0c:	eec77a87 	fdivs	s15, s15, s14
  570e10:	ed9f7a05 	flds	s14, [pc, #20]
  570e14:	ee688aa7 	fmuls	s17, s17, s15
  570e18:	ee279a87 	fmuls	s18, s15, s14
  570e1c:	ee288a27 	fmuls	s16, s16, s15
  570e20:	eaffffb8 	b	570d08 <_ZNK9Character14isFacingTargetEP11LevelObject+0x80>
  570e24:	3f7d70a4 	.word	0x3f7d70a4
  570e28:	3f733333 	.word	0x3f733333
  570e2c:	00000000 	.word	0x00000000
