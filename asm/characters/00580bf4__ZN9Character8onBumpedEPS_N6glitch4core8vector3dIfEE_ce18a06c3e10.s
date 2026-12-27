/* _ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE
 * Character::onBumped(Character*, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5622
 * Address: 0x00580bf4  Size: 0x2f4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 5622
 * Status: analysis listing
 */

00580bf4 <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE>:
  580bf4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  580bf8:	ed2d8b02 	vstmdb	sp!, {d8}
  580bfc:	e24dd030 	sub	sp, sp, #48	; 0x30
  580c00:	e1a04000 	mov	r4, r0
  580c04:	e1a05001 	mov	r5, r1
  580c08:	e1a0a002 	mov	sl, r2
  580c0c:	ebf8e26a 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  580c10:	e3500000 	cmp	r0, #0	; 0x0
  580c14:	1a000002 	bne	580c24 <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE+0x30>
  580c18:	e28dd030 	add	sp, sp, #48	; 0x30
  580c1c:	ecbd8b02 	vldmia	sp!, {d8}
  580c20:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  580c24:	e285006c 	add	r0, r5, #108	; 0x6c
  580c28:	e3a01077 	mov	r1, #119	; 0x77
  580c2c:	ebfd31d3 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  580c30:	e3500000 	cmp	r0, #0	; 0x0
  580c34:	1afffff7 	bne	580c18 <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE+0x24>
  580c38:	e5d43625 	ldrb	r3, [r4, #1573]
  580c3c:	e3530000 	cmp	r3, #0	; 0x0
  580c40:	1afffff4 	bne	580c18 <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE+0x24>
  580c44:	e5943670 	ldr	r3, [r4, #1648]
  580c48:	e3130010 	tst	r3, #16	; 0x10
  580c4c:	1afffff1 	bne	580c18 <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE+0x24>
  580c50:	e5d5997e 	ldrb	r9, [r5, #2430]
  580c54:	e28d0024 	add	r0, sp, #36	; 0x24
  580c58:	e5845628 	str	r5, [r4, #1576]
  580c5c:	e1a01004 	mov	r1, r4
  580c60:	e3590000 	cmp	r9, #0	; 0x0
  580c64:	13a03003 	movne	r3, #3	; 0x3
  580c68:	0594362c 	ldreq	r3, [r4, #1580]
  580c6c:	02833001 	addeq	r3, r3, #1	; 0x1
  580c70:	e584362c 	str	r3, [r4, #1580]
  580c74:	e5943000 	ldr	r3, [r4]
  580c78:	e1a0e00f 	mov	lr, pc
  580c7c:	e593f078 	ldr	pc, [r3, #120]
  580c80:	ed9a7a01 	flds	s14, [sl, #4]
  580c84:	eddd7a0a 	flds	s15, [sp, #40]
  580c88:	ee278a67 	fnmuls	s16, s14, s15
  580c8c:	edda6a00 	flds	s13, [sl]
  580c90:	eddd7a09 	flds	s15, [sp, #36]
  580c94:	ed9a7a02 	flds	s14, [sl, #8]
  580c98:	ee068ae7 	fnmacs	s16, s13, s15
  580c9c:	eddd7a0b 	flds	s15, [sp, #44]
  580ca0:	ee078a67 	fnmacs	s16, s14, s15
  580ca4:	eeb58ac0 	fcmpezs	s16
  580ca8:	eef1fa10 	fmstat
  580cac:	ca000064 	bgt	580e44 <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE+0x250>
  580cb0:	ed9f8a8a 	flds	s16, [pc, #552]
  580cb4:	e5943000 	ldr	r3, [r4]
  580cb8:	e28d0018 	add	r0, sp, #24	; 0x18
  580cbc:	e1a01004 	mov	r1, r4
  580cc0:	e1a0e00f 	mov	lr, pc
  580cc4:	e593f074 	ldr	pc, [r3, #116]
  580cc8:	ed9a7a01 	flds	s14, [sl, #4]
  580ccc:	eddd7a07 	flds	s15, [sp, #28]
  580cd0:	ee677a67 	fnmuls	s15, s14, s15
  580cd4:	ed9a6a00 	flds	s12, [sl]
  580cd8:	ed9d7a06 	flds	s14, [sp, #24]
  580cdc:	edda6a02 	flds	s13, [sl, #8]
  580ce0:	ee467a47 	fnmacs	s15, s12, s14
  580ce4:	ed9d7a08 	flds	s14, [sp, #32]
  580ce8:	ee467ac7 	fnmacs	s15, s13, s14
  580cec:	eeb48ae7 	fcmpes	s16, s15
  580cf0:	eef1fa10 	fmstat
  580cf4:	53a0701c 	movpl	r7, #28	; 0x1c
  580cf8:	53a0801e 	movpl	r8, #30	; 0x1e
  580cfc:	5a00000a 	bpl	580d2c <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE+0x138>
  580d00:	e3590000 	cmp	r9, #0	; 0x0
  580d04:	03a0701c 	moveq	r7, #28	; 0x1c
  580d08:	03a0801e 	moveq	r8, #30	; 0x1e
  580d0c:	0eb08a67 	fcpyseq	s16, s15
  580d10:	03a06016 	moveq	r6, #22	; 0x16
  580d14:	13a07023 	movne	r7, #35	; 0x23
  580d18:	13a08024 	movne	r8, #36	; 0x24
  580d1c:	13a06022 	movne	r6, #34	; 0x22
  580d20:	13a03007 	movne	r3, #7	; 0x7
  580d24:	15843890 	strne	r3, [r4, #2192]
  580d28:	1eb08a67 	fcpysne	s16, s15
  580d2c:	e5943000 	ldr	r3, [r4]
  580d30:	e28d000c 	add	r0, sp, #12	; 0xc
  580d34:	e1a01004 	mov	r1, r4
  580d38:	e1a0e00f 	mov	lr, pc
  580d3c:	e593f078 	ldr	pc, [r3, #120]
  580d40:	ed9d7a04 	flds	s14, [sp, #16]
  580d44:	edda7a01 	flds	s15, [sl, #4]
  580d48:	ee677a27 	fmuls	s15, s14, s15
  580d4c:	edda6a00 	flds	s13, [sl]
  580d50:	ed9d6a03 	flds	s12, [sp, #12]
  580d54:	ed9a7a02 	flds	s14, [sl, #8]
  580d58:	ee467a26 	fmacs	s15, s12, s13
  580d5c:	eddd6a05 	flds	s13, [sp, #20]
  580d60:	ee467a87 	fmacs	s15, s13, s14
  580d64:	eeb48ae7 	fcmpes	s16, s15
  580d68:	eef1fa10 	fmstat
  580d6c:	5a000008 	bpl	580d94 <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE+0x1a0>
  580d70:	e3590000 	cmp	r9, #0	; 0x0
  580d74:	03a06015 	moveq	r6, #21	; 0x15
  580d78:	13a07020 	movne	r7, #32	; 0x20
  580d7c:	0eb08a67 	fcpyseq	s16, s15
  580d80:	13a08021 	movne	r8, #33	; 0x21
  580d84:	13a0601f 	movne	r6, #31	; 0x1f
  580d88:	13a03002 	movne	r3, #2	; 0x2
  580d8c:	15843890 	strne	r3, [r4, #2192]
  580d90:	1eb08a67 	fcpysne	s16, s15
  580d94:	e5943000 	ldr	r3, [r4]
  580d98:	e1a0000d 	mov	r0, sp
  580d9c:	e1a01004 	mov	r1, r4
  580da0:	e1a0e00f 	mov	lr, pc
  580da4:	e593f074 	ldr	pc, [r3, #116]
  580da8:	ed9d7a01 	flds	s14, [sp, #4]
  580dac:	edda7a01 	flds	s15, [sl, #4]
  580db0:	ee677a27 	fmuls	s15, s14, s15
  580db4:	edda6a00 	flds	s13, [sl]
  580db8:	ed9d6a00 	flds	s12, [sp]
  580dbc:	ed9a7a02 	flds	s14, [sl, #8]
  580dc0:	ee467a26 	fmacs	s15, s12, s13
  580dc4:	eddd6a02 	flds	s13, [sp, #8]
  580dc8:	ee467a87 	fmacs	s15, s13, s14
  580dcc:	eeb48ae7 	fcmpes	s16, s15
  580dd0:	eef1fa10 	fmstat
  580dd4:	5a000020 	bpl	580e5c <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE+0x268>
  580dd8:	e3590000 	cmp	r9, #0	; 0x0
  580ddc:	0a000033 	beq	580eb0 <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE+0x2bc>
  580de0:	e3a03005 	mov	r3, #5	; 0x5
  580de4:	e1a00005 	mov	r0, r5
  580de8:	e5843890 	str	r3, [r4, #2192]
  580dec:	e3a01011 	mov	r1, #17	; 0x11
  580df0:	e5953000 	ldr	r3, [r5]
  580df4:	e3a07026 	mov	r7, #38	; 0x26
  580df8:	e1a0e00f 	mov	lr, pc
  580dfc:	e593f0d8 	ldr	pc, [r3, #216]
  580e00:	e3a08027 	mov	r8, #39	; 0x27
  580e04:	e3a06025 	mov	r6, #37	; 0x25
  580e08:	e1a02006 	mov	r2, r6
  580e0c:	e1a00004 	mov	r0, r4
  580e10:	e3a01046 	mov	r1, #70	; 0x46
  580e14:	ebffd8e4 	bl	5771ac <_ZN9Character9setActionEii>
  580e18:	e1a00004 	mov	r0, r4
  580e1c:	e1a02008 	mov	r2, r8
  580e20:	e3a01041 	mov	r1, #65	; 0x41
  580e24:	ebffd8e0 	bl	5771ac <_ZN9Character9setActionEii>
  580e28:	e1a00004 	mov	r0, r4
  580e2c:	e1a02007 	mov	r2, r7
  580e30:	e3a01043 	mov	r1, #67	; 0x43
  580e34:	ebffd8dc 	bl	5771ac <_ZN9Character9setActionEii>
  580e38:	e1a00004 	mov	r0, r4
  580e3c:	ebfff205 	bl	57d658 <_ZN9Character8fallDownEv>
  580e40:	eaffff74 	b	580c18 <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE+0x24>
  580e44:	e3590000 	cmp	r9, #0	; 0x0
  580e48:	13a03003 	movne	r3, #3	; 0x3
  580e4c:	03a06014 	moveq	r6, #20	; 0x14
  580e50:	13a0601a 	movne	r6, #26	; 0x1a
  580e54:	15843890 	strne	r3, [r4, #2192]
  580e58:	eaffff95 	b	580cb4 <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE+0xc0>
  580e5c:	e1a00005 	mov	r0, r5
  580e60:	e5953000 	ldr	r3, [r5]
  580e64:	e3a01011 	mov	r1, #17	; 0x11
  580e68:	e1a0e00f 	mov	lr, pc
  580e6c:	e593f0d8 	ldr	pc, [r3, #216]
  580e70:	e3590000 	cmp	r9, #0	; 0x0
  580e74:	1affffe3 	bne	580e08 <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE+0x214>
  580e78:	e1a02006 	mov	r2, r6
  580e7c:	e1a00004 	mov	r0, r4
  580e80:	e3a01013 	mov	r1, #19	; 0x13
  580e84:	ebffd8c8 	bl	5771ac <_ZN9Character9setActionEii>
  580e88:	e2843e63 	add	r3, r4, #1584	; 0x630
  580e8c:	e2833004 	add	r3, r3, #4	; 0x4
  580e90:	eddf7a13 	flds	s15, [pc, #76]
  580e94:	ed937a00 	flds	s14, [r3]
  580e98:	eeb47a67 	fcmps	s14, s15
  580e9c:	eef1fa10 	fmstat
  580ea0:	0a000009 	beq	580ecc <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE+0x2d8>
  580ea4:	e3a03001 	mov	r3, #1	; 0x1
  580ea8:	e5c43625 	strb	r3, [r4, #1573]
  580eac:	eaffff59 	b	580c18 <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE+0x24>
  580eb0:	e1a00005 	mov	r0, r5
  580eb4:	e5953000 	ldr	r3, [r5]
  580eb8:	e3a01011 	mov	r1, #17	; 0x11
  580ebc:	e3a06017 	mov	r6, #23	; 0x17
  580ec0:	e1a0e00f 	mov	lr, pc
  580ec4:	e593f0d8 	ldr	pc, [r3, #216]
  580ec8:	eaffffea 	b	580e78 <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE+0x284>
  580ecc:	e30317bd 	movw	r1, #14269	; 0x37bd
  580ed0:	e1a00004 	mov	r0, r4
  580ed4:	e3431586 	movt	r1, #13702	; 0x3586
  580ed8:	ebffb7b8 	bl	56edc0 <_ZN9Character7setMassEf>
  580edc:	eafffff0 	b	580ea4 <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE+0x2b0>
  580ee0:	00000000 	.word	0x00000000
  580ee4:	3851b717 	.word	0x3851b717
