/* _ZN19DeliverySideMissionD1Ev
 * DeliverySideMission::~DeliverySideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17729
 * Address: 0x0047b378  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:DeliverySideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17729
 * Status: analysis listing
 */

0047b378 <_ZN19DeliverySideMissionD1Ev>:
  47b378:	e92d4030 	push	{r4, r5, lr}
  47b37c:	e59f505c 	ldr	r5, [pc, #92]	; 47b3e0 <_ZN19DeliverySideMissionD1Ev+0x68>
  47b380:	e59f305c 	ldr	r3, [pc, #92]	; 47b3e4 <_ZN19DeliverySideMissionD1Ev+0x6c>
  47b384:	e1a04000 	mov	r4, r0
  47b388:	e08f5005 	add	r5, pc, r5
  47b38c:	e5900028 	ldr	r0, [r0, #40]
  47b390:	e24dd00c 	sub	sp, sp, #12	; 0xc
  47b394:	e7953003 	ldr	r3, [r5, r3]
  47b398:	e3500000 	cmp	r0, #0	; 0x0
  47b39c:	e584002c 	str	r0, [r4, #44]
  47b3a0:	e2833008 	add	r3, r3, #8	; 0x8
  47b3a4:	e5843000 	str	r3, [r4]
  47b3a8:	0a000001 	beq	47b3b4 <_ZN19DeliverySideMissionD1Ev+0x3c>
  47b3ac:	e3a01000 	mov	r1, #0	; 0x0
  47b3b0:	ebfc43f2 	bl	38c380 <_Z10CustomFreePvi>
  47b3b4:	e59f302c 	ldr	r3, [pc, #44]	; 47b3e8 <_ZN19DeliverySideMissionD1Ev+0x70>
  47b3b8:	e28d1004 	add	r1, sp, #4	; 0x4
  47b3bc:	e5940024 	ldr	r0, [r4, #36]
  47b3c0:	e7953003 	ldr	r3, [r5, r3]
  47b3c4:	e240000c 	sub	r0, r0, #12	; 0xc
  47b3c8:	e2833008 	add	r3, r3, #8	; 0x8
  47b3cc:	e5843000 	str	r3, [r4]
  47b3d0:	ebfe2722 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  47b3d4:	e1a00004 	mov	r0, r4
  47b3d8:	e28dd00c 	add	sp, sp, #12	; 0xc
  47b3dc:	e8bd8030 	pop	{r4, r5, pc}
  47b3e0:	00a0a11c 	.word	0x00a0a11c
  47b3e4:	00001b58 	.word	0x00001b58
  47b3e8:	0000455c 	.word	0x0000455c
