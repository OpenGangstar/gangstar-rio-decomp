/* _ZN8TeleportC1Eb
 * Teleport::Teleport(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23437
 * Address: 0x004c7620  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23437
 * Status: analysis listing
 */

004c7620 <_ZN8TeleportC1Eb>:
  4c7620:	e92d4030 	push	{r4, r5, lr}
  4c7624:	e59f5050 	ldr	r5, [pc, #80]	; 4c767c <_ZN8TeleportC1Eb+0x5c>
  4c7628:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4c762c:	e1a04000 	mov	r4, r0
  4c7630:	ebfefc86 	bl	486850 <_ZN10CheckpointC2Eb>
  4c7634:	e59f3044 	ldr	r3, [pc, #68]	; 4c7680 <_ZN8TeleportC1Eb+0x60>
  4c7638:	e08f5005 	add	r5, pc, r5
  4c763c:	e28d0008 	add	r0, sp, #8	; 0x8
  4c7640:	e3a02000 	mov	r2, #0	; 0x0
  4c7644:	e3a01001 	mov	r1, #1	; 0x1
  4c7648:	e7953003 	ldr	r3, [r5, r3]
  4c764c:	e5c410a1 	strb	r1, [r4, #161]
  4c7650:	e58420a4 	str	r2, [r4, #164]
  4c7654:	e2831f47 	add	r1, r3, #284	; 0x11c
  4c7658:	e2833008 	add	r3, r3, #8	; 0x8
  4c765c:	e5841004 	str	r1, [r4, #4]
  4c7660:	e5204004 	str	r4, [r0, #-4]!
  4c7664:	e5c420a0 	strb	r2, [r4, #160]
  4c7668:	e5843000 	str	r3, [r4]
  4c766c:	eb015911 	bl	51dab8 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2bfc>
  4c7670:	e1a00004 	mov	r0, r4
  4c7674:	e28dd00c 	add	sp, sp, #12	; 0xc
  4c7678:	e8bd8030 	pop	{r4, r5, pc}
  4c767c:	009bde6c 	.word	0x009bde6c
  4c7680:	000047ec 	.word	0x000047ec
