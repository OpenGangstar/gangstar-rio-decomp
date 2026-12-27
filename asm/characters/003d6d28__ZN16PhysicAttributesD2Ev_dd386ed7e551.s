/* _ZN16PhysicAttributesD2Ev
 * PhysicAttributes::~PhysicAttributes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35930
 * Address: 0x003d6d28  Size: 0x134
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 35930
 * Status: analysis listing
 */

003d6d28 <_ZN16PhysicAttributesD2Ev>:
  3d6d28:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3d6d2c:	e5903000 	ldr	r3, [r0]
  3d6d30:	e1a05000 	mov	r5, r0
  3d6d34:	e3530000 	cmp	r3, #0	; 0x0
  3d6d38:	ba00003d 	blt	3d6e34 <_ZN16PhysicAttributesD2Ev+0x10c>
  3d6d3c:	e59f2110 	ldr	r2, [pc, #272]	; 3d6e54 <_ZN16PhysicAttributesD2Ev+0x12c>
  3d6d40:	e3a06000 	mov	r6, #0	; 0x0
  3d6d44:	e79f2002 	ldr	r2, [pc, r2]
  3d6d48:	e7c26003 	strb	r6, [r2, r3]
  3d6d4c:	e5903098 	ldr	r3, [r0, #152]
  3d6d50:	e1530006 	cmp	r3, r6
  3d6d54:	da000012 	ble	3d6da4 <_ZN16PhysicAttributesD2Ev+0x7c>
  3d6d58:	e59f30f8 	ldr	r3, [pc, #248]	; 3d6e58 <_ZN16PhysicAttributesD2Ev+0x130>
  3d6d5c:	e1a08006 	mov	r8, r6
  3d6d60:	e79f7003 	ldr	r7, [pc, r3]
  3d6d64:	e3a04000 	mov	r4, #0	; 0x0
  3d6d68:	e5953094 	ldr	r3, [r5, #148]
  3d6d6c:	e284101c 	add	r1, r4, #28	; 0x1c
  3d6d70:	e5970000 	ldr	r0, [r7]
  3d6d74:	e2844001 	add	r4, r4, #1	; 0x1
  3d6d78:	e0833006 	add	r3, r3, r6
  3d6d7c:	e3a02001 	mov	r2, #1	; 0x1
  3d6d80:	e0831101 	add	r1, r3, r1, lsl #2
  3d6d84:	ebffe29d 	bl	3cf800 <_Z11DestroyBodyP7b2WorldRP6b2Bodyb>
  3d6d88:	e3540078 	cmp	r4, #120	; 0x78
  3d6d8c:	1afffff5 	bne	3d6d68 <_ZN16PhysicAttributesD2Ev+0x40>
  3d6d90:	e5953098 	ldr	r3, [r5, #152]
  3d6d94:	e2888001 	add	r8, r8, #1	; 0x1
  3d6d98:	e2866f9a 	add	r6, r6, #616	; 0x268
  3d6d9c:	e1530008 	cmp	r3, r8
  3d6da0:	caffffef 	bgt	3d6d64 <_ZN16PhysicAttributesD2Ev+0x3c>
  3d6da4:	e5950094 	ldr	r0, [r5, #148]
  3d6da8:	e2856094 	add	r6, r5, #148	; 0x94
  3d6dac:	e3500000 	cmp	r0, #0	; 0x0
  3d6db0:	0a00000d 	beq	3d6dec <_ZN16PhysicAttributesD2Ev+0xc4>
  3d6db4:	e5103004 	ldr	r3, [r0, #-4]
  3d6db8:	e3a04f9a 	mov	r4, #616	; 0x268
  3d6dbc:	e0240394 	mla	r4, r4, r3, r0
  3d6dc0:	e1500004 	cmp	r0, r4
  3d6dc4:	0a000006 	beq	3d6de4 <_ZN16PhysicAttributesD2Ev+0xbc>
  3d6dc8:	e2444f9a 	sub	r4, r4, #616	; 0x268
  3d6dcc:	e1a00004 	mov	r0, r4
  3d6dd0:	ebffe37b 	bl	3cfbc4 <_ZN10PhysicInfoD1Ev>
  3d6dd4:	e5963000 	ldr	r3, [r6]
  3d6dd8:	e1530004 	cmp	r3, r4
  3d6ddc:	1afffff9 	bne	3d6dc8 <_ZN16PhysicAttributesD2Ev+0xa0>
  3d6de0:	e5950094 	ldr	r0, [r5, #148]
  3d6de4:	e2400008 	sub	r0, r0, #8	; 0x8
  3d6de8:	ebfed61f 	bl	38c66c <_ZdaPv>
  3d6dec:	e595003c 	ldr	r0, [r5, #60]
  3d6df0:	e3a01000 	mov	r1, #0	; 0x0
  3d6df4:	e5851094 	str	r1, [r5, #148]
  3d6df8:	e1500001 	cmp	r0, r1
  3d6dfc:	0a000000 	beq	3d6e04 <_ZN16PhysicAttributesD2Ev+0xdc>
  3d6e00:	ebfed55e 	bl	38c380 <_Z10CustomFreePvi>
  3d6e04:	e5950030 	ldr	r0, [r5, #48]
  3d6e08:	e3500000 	cmp	r0, #0	; 0x0
  3d6e0c:	0a000001 	beq	3d6e18 <_ZN16PhysicAttributesD2Ev+0xf0>
  3d6e10:	e3a01000 	mov	r1, #0	; 0x0
  3d6e14:	ebfed559 	bl	38c380 <_Z10CustomFreePvi>
  3d6e18:	e5950020 	ldr	r0, [r5, #32]
  3d6e1c:	e3500000 	cmp	r0, #0	; 0x0
  3d6e20:	0a000001 	beq	3d6e2c <_ZN16PhysicAttributesD2Ev+0x104>
  3d6e24:	e3a01000 	mov	r1, #0	; 0x0
  3d6e28:	ebfed554 	bl	38c380 <_Z10CustomFreePvi>
  3d6e2c:	e1a00005 	mov	r0, r5
  3d6e30:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3d6e34:	e590003c 	ldr	r0, [r0, #60]
  3d6e38:	e3500000 	cmp	r0, #0	; 0x0
  3d6e3c:	0a000001 	beq	3d6e48 <_ZN16PhysicAttributesD2Ev+0x120>
  3d6e40:	e3a01000 	mov	r1, #0	; 0x0
  3d6e44:	ebfed54d 	bl	38c380 <_Z10CustomFreePvi>
  3d6e48:	e2850030 	add	r0, r5, #48	; 0x30
  3d6e4c:	eb008308 	bl	3f7a74 <_ZNSt6vectorI11TriangleUID13GameAllocatorIS0_EED1Ev>
  3d6e50:	eafffff0 	b	3d6e18 <_ZN16PhysicAttributesD2Ev+0xf0>
  3d6e54:	00ab15e0 	.word	0x00ab15e0
  3d6e58:	00ab0070 	.word	0x00ab0070
