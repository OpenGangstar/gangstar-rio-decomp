/* _ZN16PhysicAttributesD1Ev
 * PhysicAttributes::~PhysicAttributes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23775
 * Address: 0x003d6e5c  Size: 0x134
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 23775
 * Status: analysis listing
 */

003d6e5c <_ZN16PhysicAttributesD1Ev>:
  3d6e5c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3d6e60:	e5903000 	ldr	r3, [r0]
  3d6e64:	e1a05000 	mov	r5, r0
  3d6e68:	e3530000 	cmp	r3, #0	; 0x0
  3d6e6c:	ba00003d 	blt	3d6f68 <_ZN16PhysicAttributesD1Ev+0x10c>
  3d6e70:	e59f2110 	ldr	r2, [pc, #272]	; 3d6f88 <_ZN16PhysicAttributesD1Ev+0x12c>
  3d6e74:	e3a06000 	mov	r6, #0	; 0x0
  3d6e78:	e79f2002 	ldr	r2, [pc, r2]
  3d6e7c:	e7c26003 	strb	r6, [r2, r3]
  3d6e80:	e5903098 	ldr	r3, [r0, #152]
  3d6e84:	e1530006 	cmp	r3, r6
  3d6e88:	da000012 	ble	3d6ed8 <_ZN16PhysicAttributesD1Ev+0x7c>
  3d6e8c:	e59f30f8 	ldr	r3, [pc, #248]	; 3d6f8c <_ZN16PhysicAttributesD1Ev+0x130>
  3d6e90:	e1a08006 	mov	r8, r6
  3d6e94:	e79f7003 	ldr	r7, [pc, r3]
  3d6e98:	e3a04000 	mov	r4, #0	; 0x0
  3d6e9c:	e5953094 	ldr	r3, [r5, #148]
  3d6ea0:	e284101c 	add	r1, r4, #28	; 0x1c
  3d6ea4:	e5970000 	ldr	r0, [r7]
  3d6ea8:	e2844001 	add	r4, r4, #1	; 0x1
  3d6eac:	e0833006 	add	r3, r3, r6
  3d6eb0:	e3a02001 	mov	r2, #1	; 0x1
  3d6eb4:	e0831101 	add	r1, r3, r1, lsl #2
  3d6eb8:	ebffe250 	bl	3cf800 <_Z11DestroyBodyP7b2WorldRP6b2Bodyb>
  3d6ebc:	e3540078 	cmp	r4, #120	; 0x78
  3d6ec0:	1afffff5 	bne	3d6e9c <_ZN16PhysicAttributesD1Ev+0x40>
  3d6ec4:	e5953098 	ldr	r3, [r5, #152]
  3d6ec8:	e2888001 	add	r8, r8, #1	; 0x1
  3d6ecc:	e2866f9a 	add	r6, r6, #616	; 0x268
  3d6ed0:	e1530008 	cmp	r3, r8
  3d6ed4:	caffffef 	bgt	3d6e98 <_ZN16PhysicAttributesD1Ev+0x3c>
  3d6ed8:	e5950094 	ldr	r0, [r5, #148]
  3d6edc:	e2856094 	add	r6, r5, #148	; 0x94
  3d6ee0:	e3500000 	cmp	r0, #0	; 0x0
  3d6ee4:	0a00000d 	beq	3d6f20 <_ZN16PhysicAttributesD1Ev+0xc4>
  3d6ee8:	e5103004 	ldr	r3, [r0, #-4]
  3d6eec:	e3a04f9a 	mov	r4, #616	; 0x268
  3d6ef0:	e0240394 	mla	r4, r4, r3, r0
  3d6ef4:	e1500004 	cmp	r0, r4
  3d6ef8:	0a000006 	beq	3d6f18 <_ZN16PhysicAttributesD1Ev+0xbc>
  3d6efc:	e2444f9a 	sub	r4, r4, #616	; 0x268
  3d6f00:	e1a00004 	mov	r0, r4
  3d6f04:	ebffe32e 	bl	3cfbc4 <_ZN10PhysicInfoD1Ev>
  3d6f08:	e5963000 	ldr	r3, [r6]
  3d6f0c:	e1530004 	cmp	r3, r4
  3d6f10:	1afffff9 	bne	3d6efc <_ZN16PhysicAttributesD1Ev+0xa0>
  3d6f14:	e5950094 	ldr	r0, [r5, #148]
  3d6f18:	e2400008 	sub	r0, r0, #8	; 0x8
  3d6f1c:	ebfed5d2 	bl	38c66c <_ZdaPv>
  3d6f20:	e595003c 	ldr	r0, [r5, #60]
  3d6f24:	e3a01000 	mov	r1, #0	; 0x0
  3d6f28:	e5851094 	str	r1, [r5, #148]
  3d6f2c:	e1500001 	cmp	r0, r1
  3d6f30:	0a000000 	beq	3d6f38 <_ZN16PhysicAttributesD1Ev+0xdc>
  3d6f34:	ebfed511 	bl	38c380 <_Z10CustomFreePvi>
  3d6f38:	e5950030 	ldr	r0, [r5, #48]
  3d6f3c:	e3500000 	cmp	r0, #0	; 0x0
  3d6f40:	0a000001 	beq	3d6f4c <_ZN16PhysicAttributesD1Ev+0xf0>
  3d6f44:	e3a01000 	mov	r1, #0	; 0x0
  3d6f48:	ebfed50c 	bl	38c380 <_Z10CustomFreePvi>
  3d6f4c:	e5950020 	ldr	r0, [r5, #32]
  3d6f50:	e3500000 	cmp	r0, #0	; 0x0
  3d6f54:	0a000001 	beq	3d6f60 <_ZN16PhysicAttributesD1Ev+0x104>
  3d6f58:	e3a01000 	mov	r1, #0	; 0x0
  3d6f5c:	ebfed507 	bl	38c380 <_Z10CustomFreePvi>
  3d6f60:	e1a00005 	mov	r0, r5
  3d6f64:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3d6f68:	e590003c 	ldr	r0, [r0, #60]
  3d6f6c:	e3500000 	cmp	r0, #0	; 0x0
  3d6f70:	0a000001 	beq	3d6f7c <_ZN16PhysicAttributesD1Ev+0x120>
  3d6f74:	e3a01000 	mov	r1, #0	; 0x0
  3d6f78:	ebfed500 	bl	38c380 <_Z10CustomFreePvi>
  3d6f7c:	e2850030 	add	r0, r5, #48	; 0x30
  3d6f80:	eb0082bb 	bl	3f7a74 <_ZNSt6vectorI11TriangleUID13GameAllocatorIS0_EED1Ev>
  3d6f84:	eafffff0 	b	3d6f4c <_ZN16PhysicAttributesD1Ev+0xf0>
  3d6f88:	00ab14ac 	.word	0x00ab14ac
  3d6f8c:	00aaff3c 	.word	0x00aaff3c
