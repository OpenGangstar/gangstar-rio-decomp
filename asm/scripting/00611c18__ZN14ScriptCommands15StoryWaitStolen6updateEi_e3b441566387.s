/* _ZN14ScriptCommands15StoryWaitStolen6updateEi
 * ScriptCommands::StoryWaitStolen::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 183
 * Address: 0x00611c18  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 183
 * Status: analysis listing
 */

00611c18 <_ZN14ScriptCommands15StoryWaitStolen6updateEi>:
  611c18:	e59f3134 	ldr	r3, [pc, #308]	; 611d54 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x13c>
  611c1c:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  611c20:	e79f3003 	ldr	r3, [pc, r3]
  611c24:	e5902004 	ldr	r2, [r0, #4]
  611c28:	e24dd00c 	sub	sp, sp, #12	; 0xc
  611c2c:	e5d33000 	ldrb	r3, [r3]
  611c30:	e1a05000 	mov	r5, r0
  611c34:	e3530000 	cmp	r3, #0	; 0x0
  611c38:	e5924018 	ldr	r4, [r2, #24]
  611c3c:	1a00000b 	bne	611c70 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x58>
  611c40:	e59f3110 	ldr	r3, [pc, #272]	; 611d58 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x140>
  611c44:	e79f6003 	ldr	r6, [pc, r3]
  611c48:	e5963000 	ldr	r3, [r6]
  611c4c:	e1a00003 	mov	r0, r3
  611c50:	e5933000 	ldr	r3, [r3]
  611c54:	e1a0e00f 	mov	lr, pc
  611c58:	e593f140 	ldr	pc, [r3, #320]
  611c5c:	e1540000 	cmp	r4, r0
  611c60:	0a000018 	beq	611cc8 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0xb0>
  611c64:	e3a00000 	mov	r0, #0	; 0x0
  611c68:	e28dd00c 	add	sp, sp, #12	; 0xc
  611c6c:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  611c70:	e28d0004 	add	r0, sp, #4	; 0x4
  611c74:	e1a01004 	mov	r1, r4
  611c78:	ebf6efe8 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  611c7c:	e59f00d8 	ldr	r0, [pc, #216]	; 611d5c <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x144>
  611c80:	e1a01005 	mov	r1, r5
  611c84:	e59d2004 	ldr	r2, [sp, #4]
  611c88:	e08f0000 	add	r0, pc, r0
  611c8c:	eb0bcc9d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  611c90:	e59d6004 	ldr	r6, [sp, #4]
  611c94:	e59f30c4 	ldr	r3, [pc, #196]	; 611d60 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x148>
  611c98:	e246600c 	sub	r6, r6, #12	; 0xc
  611c9c:	e79f3003 	ldr	r3, [pc, r3]
  611ca0:	e1560003 	cmp	r6, r3
  611ca4:	0affffe5 	beq	611c40 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x28>
  611ca8:	e2860008 	add	r0, r6, #8	; 0x8
  611cac:	e3e01000 	mvn	r1, #0	; 0x0
  611cb0:	eb19c88a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  611cb4:	e3500000 	cmp	r0, #0	; 0x0
  611cb8:	caffffe0 	bgt	611c40 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x28>
  611cbc:	e1a00006 	mov	r0, r6
  611cc0:	ebf5ea0d 	bl	38c4fc <_Z10GlitchFreePv>
  611cc4:	eaffffdd 	b	611c40 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x28>
  611cc8:	e5963000 	ldr	r3, [r6]
  611ccc:	e5932884 	ldr	r2, [r3, #2180]
  611cd0:	e3520000 	cmp	r2, #0	; 0x0
  611cd4:	0affffe2 	beq	611c64 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x4c>
  611cd8:	e30028b8 	movw	r2, #2232	; 0x8b8
  611cdc:	e18380d2 	ldrd	r8, [r3, r2]
  611ce0:	e3a02c01 	mov	r2, #256	; 0x100
  611ce4:	e3a03000 	mov	r3, #0	; 0x0
  611ce8:	e0086002 	and	r6, r8, r2
  611cec:	e0097003 	and	r7, r9, r3
  611cf0:	e3560c01 	cmp	r6, #256	; 0x100
  611cf4:	1affffda 	bne	611c64 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x4c>
  611cf8:	e3570000 	cmp	r7, #0	; 0x0
  611cfc:	1affffd8 	bne	611c64 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x4c>
  611d00:	e5d53010 	ldrb	r3, [r5, #16]
  611d04:	e3530000 	cmp	r3, #0	; 0x0
  611d08:	03a00001 	moveq	r0, #1	; 0x1
  611d0c:	0affffd5 	beq	611c68 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x50>
  611d10:	e3e01000 	mvn	r1, #0	; 0x0
  611d14:	ebf6e639 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  611d18:	e3a02001 	mov	r2, #1	; 0x1
  611d1c:	e1a00004 	mov	r0, r4
  611d20:	e1a01007 	mov	r1, r7
  611d24:	ebf839f7 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  611d28:	ebf5fb37 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  611d2c:	e1a01004 	mov	r1, r4
  611d30:	ebf90f19 	bl	45599c <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject>
  611d34:	ebf87d62 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  611d38:	e1a04000 	mov	r4, r0
  611d3c:	e5900000 	ldr	r0, [r0]
  611d40:	ebf87a00 	bl	430548 <_ZN3GPS5cleanEv>
  611d44:	e3a00001 	mov	r0, #1	; 0x1
  611d48:	e5943044 	ldr	r3, [r4, #68]
  611d4c:	e5843048 	str	r3, [r4, #72]
  611d50:	eaffffc4 	b	611c68 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x50>
  611d54:	00877d68 	.word	0x00877d68
  611d58:	00876fa8 	.word	0x00876fa8
  611d5c:	00742e4c 	.word	0x00742e4c
  611d60:	0087627c 	.word	0x0087627c
