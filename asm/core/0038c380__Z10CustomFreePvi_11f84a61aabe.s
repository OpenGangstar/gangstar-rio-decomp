/* _Z10CustomFreePvi
 * CustomFree(void*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10893
 * Address: 0x0038c380  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomFree
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10893
 * Status: analysis listing
 */

0038c380 <_Z10CustomFreePvi>:
  38c380:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  38c384:	e59f5090 	ldr	r5, [pc, #144]	; 38c41c <_Z10CustomFreePvi+0x9c>
  38c388:	e59f7090 	ldr	r7, [pc, #144]	; 38c420 <_Z10CustomFreePvi+0xa0>
  38c38c:	e1a06000 	mov	r6, r0
  38c390:	e08f5005 	add	r5, pc, r5
  38c394:	e7954007 	ldr	r4, [r5, r7]
  38c398:	e5943000 	ldr	r3, [r4]
  38c39c:	e3530000 	cmp	r3, #0	; 0x0
  38c3a0:	0a000003 	beq	38c3b4 <_Z10CustomFreePvi+0x34>
  38c3a4:	e5938018 	ldr	r8, [r3, #24]
  38c3a8:	ebff9136 	bl	370888 <_ZN3glf11GlobalsBaseD1Ev-0xcc0>
  38c3ac:	e1580000 	cmp	r8, r0
  38c3b0:	0a000009 	beq	38c3dc <_Z10CustomFreePvi+0x5c>
  38c3b4:	e3560000 	cmp	r6, #0	; 0x0
  38c3b8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  38c3bc:	ebffff7a 	bl	38c1ac <_Z9GetMemMgrv>
  38c3c0:	e59f305c 	ldr	r3, [pc, #92]	; 38c424 <_Z10CustomFreePvi+0xa4>
  38c3c4:	e7953003 	ldr	r3, [r5, r3]
  38c3c8:	e1560003 	cmp	r6, r3
  38c3cc:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  38c3d0:	e1a00006 	mov	r0, r6
  38c3d4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  38c3d8:	eaff9088 	b	370600 <_ZN3glf11GlobalsBaseD1Ev-0xf48>
  38c3dc:	e5944000 	ldr	r4, [r4]
  38c3e0:	e5943004 	ldr	r3, [r4, #4]
  38c3e4:	e1560003 	cmp	r6, r3
  38c3e8:	3a000003 	bcc	38c3fc <_Z10CustomFreePvi+0x7c>
  38c3ec:	e5942008 	ldr	r2, [r4, #8]
  38c3f0:	e0833002 	add	r3, r3, r2
  38c3f4:	e1560003 	cmp	r6, r3
  38c3f8:	98bd81f0 	popls	{r4, r5, r6, r7, r8, pc}
  38c3fc:	e7955007 	ldr	r5, [r5, r7]
  38c400:	e3a03000 	mov	r3, #0	; 0x0
  38c404:	e1a00006 	mov	r0, r6
  38c408:	e1a01003 	mov	r1, r3
  38c40c:	e5853000 	str	r3, [r5]
  38c410:	ebffffda 	bl	38c380 <_Z10CustomFreePvi>
  38c414:	e5854000 	str	r4, [r5]
  38c418:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  38c41c:	00af9114 	.word	0x00af9114
  38c420:	00000620 	.word	0x00000620
  38c424:	0000096c 	.word	0x0000096c
