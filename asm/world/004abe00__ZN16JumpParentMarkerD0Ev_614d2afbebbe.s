/* _ZN16JumpParentMarkerD0Ev
 * JumpParentMarker::~JumpParentMarker()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3357
 * Address: 0x004abe00  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:JumpParentMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3357
 * Status: analysis listing
 */

004abe00 <_ZN16JumpParentMarkerD0Ev>:
  4abe00:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4abe04:	e59fa0b4 	ldr	sl, [pc, #180]	; 4abec0 <_ZN16JumpParentMarkerD0Ev+0xc0>
  4abe08:	e59f30b4 	ldr	r3, [pc, #180]	; 4abec4 <_ZN16JumpParentMarkerD0Ev+0xc4>
  4abe0c:	e1a08000 	mov	r8, r0
  4abe10:	e08fa00a 	add	sl, pc, sl
  4abe14:	e5904088 	ldr	r4, [r0, #136]
  4abe18:	e590608c 	ldr	r6, [r0, #140]
  4abe1c:	e79a3003 	ldr	r3, [sl, r3]
  4abe20:	e1540006 	cmp	r4, r6
  4abe24:	e2832f46 	add	r2, r3, #280	; 0x118
  4abe28:	e2833008 	add	r3, r3, #8	; 0x8
  4abe2c:	e5802004 	str	r2, [r0, #4]
  4abe30:	e5803000 	str	r3, [r0]
  4abe34:	0a000007 	beq	4abe58 <_ZN16JumpParentMarkerD0Ev+0x58>
  4abe38:	e59f3088 	ldr	r3, [pc, #136]	; 4abec8 <_ZN16JumpParentMarkerD0Ev+0xc8>
  4abe3c:	e79a7003 	ldr	r7, [sl, r3]
  4abe40:	e4945004 	ldr	r5, [r4], #4
  4abe44:	e245500c 	sub	r5, r5, #12	; 0xc
  4abe48:	e1550007 	cmp	r5, r7
  4abe4c:	1a000012 	bne	4abe9c <_ZN16JumpParentMarkerD0Ev+0x9c>
  4abe50:	e1560004 	cmp	r6, r4
  4abe54:	1afffff9 	bne	4abe40 <_ZN16JumpParentMarkerD0Ev+0x40>
  4abe58:	e5980088 	ldr	r0, [r8, #136]
  4abe5c:	e3500000 	cmp	r0, #0	; 0x0
  4abe60:	0a000001 	beq	4abe6c <_ZN16JumpParentMarkerD0Ev+0x6c>
  4abe64:	e3a01000 	mov	r1, #0	; 0x0
  4abe68:	ebfb8144 	bl	38c380 <_Z10CustomFreePvi>
  4abe6c:	e59f3058 	ldr	r3, [pc, #88]	; 4abecc <_ZN16JumpParentMarkerD0Ev+0xcc>
  4abe70:	e1a00008 	mov	r0, r8
  4abe74:	e79a3003 	ldr	r3, [sl, r3]
  4abe78:	e2832f45 	add	r2, r3, #276	; 0x114
  4abe7c:	e2833008 	add	r3, r3, #8	; 0x8
  4abe80:	e5882004 	str	r2, [r8, #4]
  4abe84:	e5883000 	str	r3, [r8]
  4abe88:	ebfc7ab5 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4abe8c:	e1a00008 	mov	r0, r8
  4abe90:	ebfb81f3 	bl	38c664 <_ZdlPv>
  4abe94:	e1a00008 	mov	r0, r8
  4abe98:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4abe9c:	e3e01000 	mvn	r1, #0	; 0x0
  4abea0:	e2850008 	add	r0, r5, #8	; 0x8
  4abea4:	eb1f600d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4abea8:	e3500000 	cmp	r0, #0	; 0x0
  4abeac:	caffffe7 	bgt	4abe50 <_ZN16JumpParentMarkerD0Ev+0x50>
  4abeb0:	e1a00005 	mov	r0, r5
  4abeb4:	e3a01000 	mov	r1, #0	; 0x0
  4abeb8:	ebfb8130 	bl	38c380 <_Z10CustomFreePvi>
  4abebc:	eaffffe3 	b	4abe50 <_ZN16JumpParentMarkerD0Ev+0x50>
  4abec0:	009d9694 	.word	0x009d9694
  4abec4:	00001df4 	.word	0x00001df4
  4abec8:	000041b8 	.word	0x000041b8
  4abecc:	00000824 	.word	0x00000824
