/* _ZN12ParentMarkerD0Ev
 * ParentMarker::~ParentMarker()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7655
 * Address: 0x004abc58  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParentMarker; source candidate from embedded path
 * Source file candidate: ParentMarker.cpp
 * Section: .text
 * Alias symbol indices: 7655
 * Status: analysis listing
 */

004abc58 <_ZN12ParentMarkerD0Ev>:
  4abc58:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4abc5c:	e59fa0b4 	ldr	sl, [pc, #180]	; 4abd18 <_ZN12ParentMarkerD0Ev+0xc0>
  4abc60:	e59f30b4 	ldr	r3, [pc, #180]	; 4abd1c <_ZN12ParentMarkerD0Ev+0xc4>
  4abc64:	e1a08000 	mov	r8, r0
  4abc68:	e08fa00a 	add	sl, pc, sl
  4abc6c:	e5904088 	ldr	r4, [r0, #136]
  4abc70:	e590608c 	ldr	r6, [r0, #140]
  4abc74:	e79a3003 	ldr	r3, [sl, r3]
  4abc78:	e1540006 	cmp	r4, r6
  4abc7c:	e2832f46 	add	r2, r3, #280	; 0x118
  4abc80:	e2833008 	add	r3, r3, #8	; 0x8
  4abc84:	e5802004 	str	r2, [r0, #4]
  4abc88:	e5803000 	str	r3, [r0]
  4abc8c:	0a000007 	beq	4abcb0 <_ZN12ParentMarkerD0Ev+0x58>
  4abc90:	e59f3088 	ldr	r3, [pc, #136]	; 4abd20 <_ZN12ParentMarkerD0Ev+0xc8>
  4abc94:	e79a7003 	ldr	r7, [sl, r3]
  4abc98:	e4945004 	ldr	r5, [r4], #4
  4abc9c:	e245500c 	sub	r5, r5, #12	; 0xc
  4abca0:	e1550007 	cmp	r5, r7
  4abca4:	1a000012 	bne	4abcf4 <_ZN12ParentMarkerD0Ev+0x9c>
  4abca8:	e1560004 	cmp	r6, r4
  4abcac:	1afffff9 	bne	4abc98 <_ZN12ParentMarkerD0Ev+0x40>
  4abcb0:	e5980088 	ldr	r0, [r8, #136]
  4abcb4:	e3500000 	cmp	r0, #0	; 0x0
  4abcb8:	0a000001 	beq	4abcc4 <_ZN12ParentMarkerD0Ev+0x6c>
  4abcbc:	e3a01000 	mov	r1, #0	; 0x0
  4abcc0:	ebfb81ae 	bl	38c380 <_Z10CustomFreePvi>
  4abcc4:	e59f3058 	ldr	r3, [pc, #88]	; 4abd24 <_ZN12ParentMarkerD0Ev+0xcc>
  4abcc8:	e1a00008 	mov	r0, r8
  4abccc:	e79a3003 	ldr	r3, [sl, r3]
  4abcd0:	e2832f45 	add	r2, r3, #276	; 0x114
  4abcd4:	e2833008 	add	r3, r3, #8	; 0x8
  4abcd8:	e5882004 	str	r2, [r8, #4]
  4abcdc:	e5883000 	str	r3, [r8]
  4abce0:	ebfc7b1f 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  4abce4:	e1a00008 	mov	r0, r8
  4abce8:	ebfb825d 	bl	38c664 <_ZdlPv>
  4abcec:	e1a00008 	mov	r0, r8
  4abcf0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4abcf4:	e3e01000 	mvn	r1, #0	; 0x0
  4abcf8:	e2850008 	add	r0, r5, #8	; 0x8
  4abcfc:	eb1f6077 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4abd00:	e3500000 	cmp	r0, #0	; 0x0
  4abd04:	caffffe7 	bgt	4abca8 <_ZN12ParentMarkerD0Ev+0x50>
  4abd08:	e1a00005 	mov	r0, r5
  4abd0c:	e3a01000 	mov	r1, #0	; 0x0
  4abd10:	ebfb819a 	bl	38c380 <_Z10CustomFreePvi>
  4abd14:	eaffffe3 	b	4abca8 <_ZN12ParentMarkerD0Ev+0x50>
  4abd18:	009d983c 	.word	0x009d983c
  4abd1c:	00001df4 	.word	0x00001df4
  4abd20:	000041b8 	.word	0x000041b8
  4abd24:	00000824 	.word	0x00000824
