/* _ZN6MyMath10GetYRotMatEff
 * MyMath::GetYRotMat(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35321
 * Address: 0x0038d63c  Size: 0x130
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35321
 * Status: analysis listing
 */

0038d63c <_ZN6MyMath10GetYRotMatEff>:
  38d63c:	eeb77a00 	fconsts	s14, #112
  38d640:	ee061a90 	fmsr	s13, r1
  38d644:	e92d07f0 	push	{r4, r5, r6, r7, r8, r9, sl}
  38d648:	eddf7a46 	flds	s15, [pc, #280]
  38d64c:	e24dd084 	sub	sp, sp, #132	; 0x84
  38d650:	edcd7a1d 	fsts	s15, [sp, #116]
  38d654:	e28d3070 	add	r3, sp, #112	; 0x70
  38d658:	e1a0c000 	mov	ip, r0
  38d65c:	edcd7a1f 	fsts	s15, [sp, #124]
  38d660:	e58d1050 	str	r1, [sp, #80]
  38d664:	e58d2058 	str	r2, [sp, #88]
  38d668:	e28d6030 	add	r6, sp, #48	; 0x30
  38d66c:	e58d2070 	str	r2, [sp, #112]
  38d670:	e28d5060 	add	r5, sp, #96	; 0x60
  38d674:	edcd7a18 	fsts	s15, [sp, #96]
  38d678:	edcd7a1a 	fsts	s15, [sp, #104]
  38d67c:	edcd7a1b 	fsts	s15, [sp, #108]
  38d680:	e28d7020 	add	r7, sp, #32	; 0x20
  38d684:	e28d8050 	add	r8, sp, #80	; 0x50
  38d688:	edcd7a15 	fsts	s15, [sp, #84]
  38d68c:	eef16a66 	fnegs	s13, s13
  38d690:	ed8d7a19 	fsts	s14, [sp, #100]
  38d694:	edcd7a17 	fsts	s15, [sp, #92]
  38d698:	e28da010 	add	sl, sp, #16	; 0x10
  38d69c:	e28d9040 	add	r9, sp, #64	; 0x40
  38d6a0:	edcd7a12 	fsts	s15, [sp, #72]
  38d6a4:	edcd7a10 	fsts	s15, [sp, #64]
  38d6a8:	edcd7a11 	fsts	s15, [sp, #68]
  38d6ac:	edcd6a1e 	fsts	s13, [sp, #120]
  38d6b0:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  38d6b4:	ed8d7a13 	fsts	s14, [sp, #76]
  38d6b8:	e1a0400d 	mov	r4, sp
  38d6bc:	e886000f 	stm	r6, {r0, r1, r2, r3}
  38d6c0:	e895000f 	ldm	r5, {r0, r1, r2, r3}
  38d6c4:	e887000f 	stm	r7, {r0, r1, r2, r3}
  38d6c8:	e898000f 	ldm	r8, {r0, r1, r2, r3}
  38d6cc:	e88a000f 	stm	sl, {r0, r1, r2, r3}
  38d6d0:	eddd7a0c 	flds	s15, [sp, #48]
  38d6d4:	edcc7a00 	fsts	s15, [ip]
  38d6d8:	e899000f 	ldm	r9, {r0, r1, r2, r3}
  38d6dc:	eddd7a08 	flds	s15, [sp, #32]
  38d6e0:	edcc7a04 	fsts	s15, [ip, #16]
  38d6e4:	eddd7a04 	flds	s15, [sp, #16]
  38d6e8:	edcc7a08 	fsts	s15, [ip, #32]
  38d6ec:	eddd7a0d 	flds	s15, [sp, #52]
  38d6f0:	edcc7a01 	fsts	s15, [ip, #4]
  38d6f4:	eddd7a09 	flds	s15, [sp, #36]
  38d6f8:	edcc7a05 	fsts	s15, [ip, #20]
  38d6fc:	e884000f 	stm	r4, {r0, r1, r2, r3}
  38d700:	eddd7a00 	flds	s15, [sp]
  38d704:	edcc7a0c 	fsts	s15, [ip, #48]
  38d708:	e1a0000c 	mov	r0, ip
  38d70c:	eddd7a05 	flds	s15, [sp, #20]
  38d710:	edcc7a09 	fsts	s15, [ip, #36]
  38d714:	eddd7a01 	flds	s15, [sp, #4]
  38d718:	edcc7a0d 	fsts	s15, [ip, #52]
  38d71c:	eddd7a0e 	flds	s15, [sp, #56]
  38d720:	edcc7a02 	fsts	s15, [ip, #8]
  38d724:	eddd7a0a 	flds	s15, [sp, #40]
  38d728:	edcc7a06 	fsts	s15, [ip, #24]
  38d72c:	eddd7a06 	flds	s15, [sp, #24]
  38d730:	edcc7a0a 	fsts	s15, [ip, #40]
  38d734:	eddd7a02 	flds	s15, [sp, #8]
  38d738:	edcc7a0e 	fsts	s15, [ip, #56]
  38d73c:	eddd7a0f 	flds	s15, [sp, #60]
  38d740:	edcc7a03 	fsts	s15, [ip, #12]
  38d744:	eddd7a0b 	flds	s15, [sp, #44]
  38d748:	edcc7a07 	fsts	s15, [ip, #28]
  38d74c:	eddd7a07 	flds	s15, [sp, #28]
  38d750:	edcc7a0b 	fsts	s15, [ip, #44]
  38d754:	eddd7a03 	flds	s15, [sp, #12]
  38d758:	edcc7a0f 	fsts	s15, [ip, #60]
  38d75c:	e28dd084 	add	sp, sp, #132	; 0x84
  38d760:	e8bd07f0 	pop	{r4, r5, r6, r7, r8, r9, sl}
  38d764:	e12fff1e 	bx	lr
  38d768:	00000000 	.word	0x00000000
