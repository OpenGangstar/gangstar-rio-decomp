/* _ZN6SkillsD2Ev
 * Skills::~Skills()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9377
 * Address: 0x004c8ca8  Size: 0x1bc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9377
 * Status: analysis listing
 */

004c8ca8 <_ZN6SkillsD2Ev>:
  4c8ca8:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c8cac:	e59f91a4 	ldr	r9, [pc, #420]	; 4c8e58 <_ZN6SkillsD2Ev+0x1b0>
  4c8cb0:	e59f21a4 	ldr	r2, [pc, #420]	; 4c8e5c <_ZN6SkillsD2Ev+0x1b4>
  4c8cb4:	e1a07000 	mov	r7, r0
  4c8cb8:	e08f9009 	add	r9, pc, r9
  4c8cbc:	e5903004 	ldr	r3, [r0, #4]
  4c8cc0:	e5906000 	ldr	r6, [r0]
  4c8cc4:	e799a002 	ldr	sl, [r9, r2]
  4c8cc8:	e59fb190 	ldr	fp, [pc, #400]	; 4c8e60 <_ZN6SkillsD2Ev+0x1b8>
  4c8ccc:	e1560003 	cmp	r6, r3
  4c8cd0:	0a00001a 	beq	4c8d40 <_ZN6SkillsD2Ev+0x98>
  4c8cd4:	e4965004 	ldr	r5, [r6], #4
  4c8cd8:	e2554000 	subs	r4, r5, #0	; 0x0
  4c8cdc:	0afffffa 	beq	4c8ccc <_ZN6SkillsD2Ev+0x24>
  4c8ce0:	e799300b 	ldr	r3, [r9, fp]
  4c8ce4:	e2833008 	add	r3, r3, #8	; 0x8
  4c8ce8:	e4843004 	str	r3, [r4], #4
  4c8cec:	e594801c 	ldr	r8, [r4, #28]
  4c8cf0:	e248800c 	sub	r8, r8, #12	; 0xc
  4c8cf4:	e158000a 	cmp	r8, sl
  4c8cf8:	1a000029 	bne	4c8da4 <_ZN6SkillsD2Ev+0xfc>
  4c8cfc:	e5943010 	ldr	r3, [r4, #16]
  4c8d00:	e3a01000 	mov	r1, #0	; 0x0
  4c8d04:	e1530001 	cmp	r3, r1
  4c8d08:	e1a00003 	mov	r0, r3
  4c8d0c:	0a000000 	beq	4c8d14 <_ZN6SkillsD2Ev+0x6c>
  4c8d10:	ebfb0d9a 	bl	38c380 <_Z10CustomFreePvi>
  4c8d14:	e5943004 	ldr	r3, [r4, #4]
  4c8d18:	e3a01000 	mov	r1, #0	; 0x0
  4c8d1c:	e1530001 	cmp	r3, r1
  4c8d20:	e1a00003 	mov	r0, r3
  4c8d24:	0a000000 	beq	4c8d2c <_ZN6SkillsD2Ev+0x84>
  4c8d28:	ebfb0d94 	bl	38c380 <_Z10CustomFreePvi>
  4c8d2c:	e1a00005 	mov	r0, r5
  4c8d30:	ebfb0e4b 	bl	38c664 <_ZdlPv>
  4c8d34:	e5973004 	ldr	r3, [r7, #4]
  4c8d38:	e1560003 	cmp	r6, r3
  4c8d3c:	1affffe4 	bne	4c8cd4 <_ZN6SkillsD2Ev+0x2c>
  4c8d40:	e5974018 	ldr	r4, [r7, #24]
  4c8d44:	e5973000 	ldr	r3, [r7]
  4c8d48:	e244400c 	sub	r4, r4, #12	; 0xc
  4c8d4c:	e154000a 	cmp	r4, sl
  4c8d50:	e5873004 	str	r3, [r7, #4]
  4c8d54:	1a000036 	bne	4c8e34 <_ZN6SkillsD2Ev+0x18c>
  4c8d58:	e5974014 	ldr	r4, [r7, #20]
  4c8d5c:	e244400c 	sub	r4, r4, #12	; 0xc
  4c8d60:	e154000a 	cmp	r4, sl
  4c8d64:	1a000029 	bne	4c8e10 <_ZN6SkillsD2Ev+0x168>
  4c8d68:	e5974010 	ldr	r4, [r7, #16]
  4c8d6c:	e244400c 	sub	r4, r4, #12	; 0xc
  4c8d70:	e154000a 	cmp	r4, sl
  4c8d74:	1a00001c 	bne	4c8dec <_ZN6SkillsD2Ev+0x144>
  4c8d78:	e597400c 	ldr	r4, [r7, #12]
  4c8d7c:	e244400c 	sub	r4, r4, #12	; 0xc
  4c8d80:	e154000a 	cmp	r4, sl
  4c8d84:	1a00000f 	bne	4c8dc8 <_ZN6SkillsD2Ev+0x120>
  4c8d88:	e5970000 	ldr	r0, [r7]
  4c8d8c:	e3500000 	cmp	r0, #0	; 0x0
  4c8d90:	0a000001 	beq	4c8d9c <_ZN6SkillsD2Ev+0xf4>
  4c8d94:	e3a01000 	mov	r1, #0	; 0x0
  4c8d98:	ebfb0d78 	bl	38c380 <_Z10CustomFreePvi>
  4c8d9c:	e1a00007 	mov	r0, r7
  4c8da0:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c8da4:	e3e01000 	mvn	r1, #0	; 0x0
  4c8da8:	e2880008 	add	r0, r8, #8	; 0x8
  4c8dac:	eb1eec4b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c8db0:	e3500000 	cmp	r0, #0	; 0x0
  4c8db4:	caffffd0 	bgt	4c8cfc <_ZN6SkillsD2Ev+0x54>
  4c8db8:	e1a00008 	mov	r0, r8
  4c8dbc:	e3a01000 	mov	r1, #0	; 0x0
  4c8dc0:	ebfb0d6e 	bl	38c380 <_Z10CustomFreePvi>
  4c8dc4:	eaffffcc 	b	4c8cfc <_ZN6SkillsD2Ev+0x54>
  4c8dc8:	e2840008 	add	r0, r4, #8	; 0x8
  4c8dcc:	e3e01000 	mvn	r1, #0	; 0x0
  4c8dd0:	eb1eec42 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c8dd4:	e3500000 	cmp	r0, #0	; 0x0
  4c8dd8:	caffffea 	bgt	4c8d88 <_ZN6SkillsD2Ev+0xe0>
  4c8ddc:	e1a00004 	mov	r0, r4
  4c8de0:	e3a01000 	mov	r1, #0	; 0x0
  4c8de4:	ebfb0d65 	bl	38c380 <_Z10CustomFreePvi>
  4c8de8:	eaffffe6 	b	4c8d88 <_ZN6SkillsD2Ev+0xe0>
  4c8dec:	e2840008 	add	r0, r4, #8	; 0x8
  4c8df0:	e3e01000 	mvn	r1, #0	; 0x0
  4c8df4:	eb1eec39 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c8df8:	e3500000 	cmp	r0, #0	; 0x0
  4c8dfc:	caffffdd 	bgt	4c8d78 <_ZN6SkillsD2Ev+0xd0>
  4c8e00:	e1a00004 	mov	r0, r4
  4c8e04:	e3a01000 	mov	r1, #0	; 0x0
  4c8e08:	ebfb0d5c 	bl	38c380 <_Z10CustomFreePvi>
  4c8e0c:	eaffffd9 	b	4c8d78 <_ZN6SkillsD2Ev+0xd0>
  4c8e10:	e2840008 	add	r0, r4, #8	; 0x8
  4c8e14:	e3e01000 	mvn	r1, #0	; 0x0
  4c8e18:	eb1eec30 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c8e1c:	e3500000 	cmp	r0, #0	; 0x0
  4c8e20:	caffffd0 	bgt	4c8d68 <_ZN6SkillsD2Ev+0xc0>
  4c8e24:	e1a00004 	mov	r0, r4
  4c8e28:	e3a01000 	mov	r1, #0	; 0x0
  4c8e2c:	ebfb0d53 	bl	38c380 <_Z10CustomFreePvi>
  4c8e30:	eaffffcc 	b	4c8d68 <_ZN6SkillsD2Ev+0xc0>
  4c8e34:	e2840008 	add	r0, r4, #8	; 0x8
  4c8e38:	e3e01000 	mvn	r1, #0	; 0x0
  4c8e3c:	eb1eec27 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c8e40:	e3500000 	cmp	r0, #0	; 0x0
  4c8e44:	caffffc3 	bgt	4c8d58 <_ZN6SkillsD2Ev+0xb0>
  4c8e48:	e1a00004 	mov	r0, r4
  4c8e4c:	e3a01000 	mov	r1, #0	; 0x0
  4c8e50:	ebfb0d4a 	bl	38c380 <_Z10CustomFreePvi>
  4c8e54:	eaffffbf 	b	4c8d58 <_ZN6SkillsD2Ev+0xb0>
  4c8e58:	009bc7ec 	.word	0x009bc7ec
  4c8e5c:	000041b8 	.word	0x000041b8
  4c8e60:	000040ac 	.word	0x000040ac
