/* _ZN6SkillsD1Ev
 * Skills::~Skills()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13728
 * Address: 0x004c8e64  Size: 0x1bc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13728
 * Status: analysis listing
 */

004c8e64 <_ZN6SkillsD1Ev>:
  4c8e64:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c8e68:	e59f91a4 	ldr	r9, [pc, #420]	; 4c9014 <_ZN6SkillsD1Ev+0x1b0>
  4c8e6c:	e59f21a4 	ldr	r2, [pc, #420]	; 4c9018 <_ZN6SkillsD1Ev+0x1b4>
  4c8e70:	e1a07000 	mov	r7, r0
  4c8e74:	e08f9009 	add	r9, pc, r9
  4c8e78:	e5903004 	ldr	r3, [r0, #4]
  4c8e7c:	e5906000 	ldr	r6, [r0]
  4c8e80:	e799a002 	ldr	sl, [r9, r2]
  4c8e84:	e59fb190 	ldr	fp, [pc, #400]	; 4c901c <_ZN6SkillsD1Ev+0x1b8>
  4c8e88:	e1560003 	cmp	r6, r3
  4c8e8c:	0a00001a 	beq	4c8efc <_ZN6SkillsD1Ev+0x98>
  4c8e90:	e4965004 	ldr	r5, [r6], #4
  4c8e94:	e2554000 	subs	r4, r5, #0	; 0x0
  4c8e98:	0afffffa 	beq	4c8e88 <_ZN6SkillsD1Ev+0x24>
  4c8e9c:	e799300b 	ldr	r3, [r9, fp]
  4c8ea0:	e2833008 	add	r3, r3, #8	; 0x8
  4c8ea4:	e4843004 	str	r3, [r4], #4
  4c8ea8:	e594801c 	ldr	r8, [r4, #28]
  4c8eac:	e248800c 	sub	r8, r8, #12	; 0xc
  4c8eb0:	e158000a 	cmp	r8, sl
  4c8eb4:	1a000029 	bne	4c8f60 <_ZN6SkillsD1Ev+0xfc>
  4c8eb8:	e5943010 	ldr	r3, [r4, #16]
  4c8ebc:	e3a01000 	mov	r1, #0	; 0x0
  4c8ec0:	e1530001 	cmp	r3, r1
  4c8ec4:	e1a00003 	mov	r0, r3
  4c8ec8:	0a000000 	beq	4c8ed0 <_ZN6SkillsD1Ev+0x6c>
  4c8ecc:	ebfb0d2b 	bl	38c380 <_Z10CustomFreePvi>
  4c8ed0:	e5943004 	ldr	r3, [r4, #4]
  4c8ed4:	e3a01000 	mov	r1, #0	; 0x0
  4c8ed8:	e1530001 	cmp	r3, r1
  4c8edc:	e1a00003 	mov	r0, r3
  4c8ee0:	0a000000 	beq	4c8ee8 <_ZN6SkillsD1Ev+0x84>
  4c8ee4:	ebfb0d25 	bl	38c380 <_Z10CustomFreePvi>
  4c8ee8:	e1a00005 	mov	r0, r5
  4c8eec:	ebfb0ddc 	bl	38c664 <_ZdlPv>
  4c8ef0:	e5973004 	ldr	r3, [r7, #4]
  4c8ef4:	e1560003 	cmp	r6, r3
  4c8ef8:	1affffe4 	bne	4c8e90 <_ZN6SkillsD1Ev+0x2c>
  4c8efc:	e5974018 	ldr	r4, [r7, #24]
  4c8f00:	e5973000 	ldr	r3, [r7]
  4c8f04:	e244400c 	sub	r4, r4, #12	; 0xc
  4c8f08:	e154000a 	cmp	r4, sl
  4c8f0c:	e5873004 	str	r3, [r7, #4]
  4c8f10:	1a000036 	bne	4c8ff0 <_ZN6SkillsD1Ev+0x18c>
  4c8f14:	e5974014 	ldr	r4, [r7, #20]
  4c8f18:	e244400c 	sub	r4, r4, #12	; 0xc
  4c8f1c:	e154000a 	cmp	r4, sl
  4c8f20:	1a000029 	bne	4c8fcc <_ZN6SkillsD1Ev+0x168>
  4c8f24:	e5974010 	ldr	r4, [r7, #16]
  4c8f28:	e244400c 	sub	r4, r4, #12	; 0xc
  4c8f2c:	e154000a 	cmp	r4, sl
  4c8f30:	1a00001c 	bne	4c8fa8 <_ZN6SkillsD1Ev+0x144>
  4c8f34:	e597400c 	ldr	r4, [r7, #12]
  4c8f38:	e244400c 	sub	r4, r4, #12	; 0xc
  4c8f3c:	e154000a 	cmp	r4, sl
  4c8f40:	1a00000f 	bne	4c8f84 <_ZN6SkillsD1Ev+0x120>
  4c8f44:	e5970000 	ldr	r0, [r7]
  4c8f48:	e3500000 	cmp	r0, #0	; 0x0
  4c8f4c:	0a000001 	beq	4c8f58 <_ZN6SkillsD1Ev+0xf4>
  4c8f50:	e3a01000 	mov	r1, #0	; 0x0
  4c8f54:	ebfb0d09 	bl	38c380 <_Z10CustomFreePvi>
  4c8f58:	e1a00007 	mov	r0, r7
  4c8f5c:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c8f60:	e3e01000 	mvn	r1, #0	; 0x0
  4c8f64:	e2880008 	add	r0, r8, #8	; 0x8
  4c8f68:	eb1eebdc 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c8f6c:	e3500000 	cmp	r0, #0	; 0x0
  4c8f70:	caffffd0 	bgt	4c8eb8 <_ZN6SkillsD1Ev+0x54>
  4c8f74:	e1a00008 	mov	r0, r8
  4c8f78:	e3a01000 	mov	r1, #0	; 0x0
  4c8f7c:	ebfb0cff 	bl	38c380 <_Z10CustomFreePvi>
  4c8f80:	eaffffcc 	b	4c8eb8 <_ZN6SkillsD1Ev+0x54>
  4c8f84:	e2840008 	add	r0, r4, #8	; 0x8
  4c8f88:	e3e01000 	mvn	r1, #0	; 0x0
  4c8f8c:	eb1eebd3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c8f90:	e3500000 	cmp	r0, #0	; 0x0
  4c8f94:	caffffea 	bgt	4c8f44 <_ZN6SkillsD1Ev+0xe0>
  4c8f98:	e1a00004 	mov	r0, r4
  4c8f9c:	e3a01000 	mov	r1, #0	; 0x0
  4c8fa0:	ebfb0cf6 	bl	38c380 <_Z10CustomFreePvi>
  4c8fa4:	eaffffe6 	b	4c8f44 <_ZN6SkillsD1Ev+0xe0>
  4c8fa8:	e2840008 	add	r0, r4, #8	; 0x8
  4c8fac:	e3e01000 	mvn	r1, #0	; 0x0
  4c8fb0:	eb1eebca 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c8fb4:	e3500000 	cmp	r0, #0	; 0x0
  4c8fb8:	caffffdd 	bgt	4c8f34 <_ZN6SkillsD1Ev+0xd0>
  4c8fbc:	e1a00004 	mov	r0, r4
  4c8fc0:	e3a01000 	mov	r1, #0	; 0x0
  4c8fc4:	ebfb0ced 	bl	38c380 <_Z10CustomFreePvi>
  4c8fc8:	eaffffd9 	b	4c8f34 <_ZN6SkillsD1Ev+0xd0>
  4c8fcc:	e2840008 	add	r0, r4, #8	; 0x8
  4c8fd0:	e3e01000 	mvn	r1, #0	; 0x0
  4c8fd4:	eb1eebc1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c8fd8:	e3500000 	cmp	r0, #0	; 0x0
  4c8fdc:	caffffd0 	bgt	4c8f24 <_ZN6SkillsD1Ev+0xc0>
  4c8fe0:	e1a00004 	mov	r0, r4
  4c8fe4:	e3a01000 	mov	r1, #0	; 0x0
  4c8fe8:	ebfb0ce4 	bl	38c380 <_Z10CustomFreePvi>
  4c8fec:	eaffffcc 	b	4c8f24 <_ZN6SkillsD1Ev+0xc0>
  4c8ff0:	e2840008 	add	r0, r4, #8	; 0x8
  4c8ff4:	e3e01000 	mvn	r1, #0	; 0x0
  4c8ff8:	eb1eebb8 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c8ffc:	e3500000 	cmp	r0, #0	; 0x0
  4c9000:	caffffc3 	bgt	4c8f14 <_ZN6SkillsD1Ev+0xb0>
  4c9004:	e1a00004 	mov	r0, r4
  4c9008:	e3a01000 	mov	r1, #0	; 0x0
  4c900c:	ebfb0cdb 	bl	38c380 <_Z10CustomFreePvi>
  4c9010:	eaffffbf 	b	4c8f14 <_ZN6SkillsD1Ev+0xb0>
  4c9014:	009bc630 	.word	0x009bc630
  4c9018:	000041b8 	.word	0x000041b8
  4c901c:	000040ac 	.word	0x000040ac
