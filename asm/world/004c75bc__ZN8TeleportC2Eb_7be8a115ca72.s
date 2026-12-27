/* _ZN8TeleportC2Eb
 * Teleport::Teleport(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34854
 * Address: 0x004c75bc  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34854
 * Status: analysis listing
 */

004c75bc <_ZN8TeleportC2Eb>:
  4c75bc:	e92d4030 	push	{r4, r5, lr}
  4c75c0:	e59f5050 	ldr	r5, [pc, #80]	; 4c7618 <_ZN8TeleportC2Eb+0x5c>
  4c75c4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4c75c8:	e1a04000 	mov	r4, r0
  4c75cc:	ebfefc9f 	bl	486850 <_ZN10CheckpointC2Eb>
  4c75d0:	e59f3044 	ldr	r3, [pc, #68]	; 4c761c <_ZN8TeleportC2Eb+0x60>
  4c75d4:	e08f5005 	add	r5, pc, r5
  4c75d8:	e28d0008 	add	r0, sp, #8	; 0x8
  4c75dc:	e3a02000 	mov	r2, #0	; 0x0
  4c75e0:	e3a01001 	mov	r1, #1	; 0x1
  4c75e4:	e7953003 	ldr	r3, [r5, r3]
  4c75e8:	e5c410a1 	strb	r1, [r4, #161]
  4c75ec:	e58420a4 	str	r2, [r4, #164]
  4c75f0:	e2831f47 	add	r1, r3, #284	; 0x11c
  4c75f4:	e2833008 	add	r3, r3, #8	; 0x8
  4c75f8:	e5841004 	str	r1, [r4, #4]
  4c75fc:	e5204004 	str	r4, [r0, #-4]!
  4c7600:	e5c420a0 	strb	r2, [r4, #160]
  4c7604:	e5843000 	str	r3, [r4]
  4c7608:	eb01592a 	bl	51dab8 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2bfc>
  4c760c:	e1a00004 	mov	r0, r4
  4c7610:	e28dd00c 	add	sp, sp, #12	; 0xc
  4c7614:	e8bd8030 	pop	{r4, r5, pc}
  4c7618:	009bded0 	.word	0x009bded0
  4c761c:	000047ec 	.word	0x000047ec
