/* _ZN6MyMath10GetXRotMatEff
 * MyMath::GetXRotMat(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25265
 * Address: 0x0038d3b0  Size: 0x134
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25265
 * Status: analysis listing
 */

0038d3b0 <_ZN6MyMath10GetXRotMatEff>:
  38d3b0:	eeb77a00 	fconsts	s14, #112
  38d3b4:	e1a0c000 	mov	ip, r0
  38d3b8:	e92d0ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp}
  38d3bc:	eddf7a47 	flds	s15, [pc, #284]
  38d3c0:	e24dd080 	sub	sp, sp, #128	; 0x80
  38d3c4:	ee061a90 	fmsr	s13, r1
  38d3c8:	e28d3070 	add	r3, sp, #112	; 0x70
  38d3cc:	edcd7a1d 	fsts	s15, [sp, #116]
  38d3d0:	edcd7a1e 	fsts	s15, [sp, #120]
  38d3d4:	edcd7a1f 	fsts	s15, [sp, #124]
  38d3d8:	e58d2064 	str	r2, [sp, #100]
  38d3dc:	e1a06002 	mov	r6, r2
  38d3e0:	e58d1068 	str	r1, [sp, #104]
  38d3e4:	e28d5030 	add	r5, sp, #48	; 0x30
  38d3e8:	e28d7060 	add	r7, sp, #96	; 0x60
  38d3ec:	edcd7a18 	fsts	s15, [sp, #96]
  38d3f0:	edcd7a1b 	fsts	s15, [sp, #108]
  38d3f4:	e28d8020 	add	r8, sp, #32	; 0x20
  38d3f8:	e28da050 	add	sl, sp, #80	; 0x50
  38d3fc:	edcd7a14 	fsts	s15, [sp, #80]
  38d400:	ed8d7a1c 	fsts	s14, [sp, #112]
  38d404:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  38d408:	eef16a66 	fnegs	s13, s13
  38d40c:	edcd7a17 	fsts	s15, [sp, #92]
  38d410:	e58d6058 	str	r6, [sp, #88]
  38d414:	e28d9010 	add	r9, sp, #16	; 0x10
  38d418:	e28db040 	add	fp, sp, #64	; 0x40
  38d41c:	edcd7a12 	fsts	s15, [sp, #72]
  38d420:	edcd7a10 	fsts	s15, [sp, #64]
  38d424:	edcd7a11 	fsts	s15, [sp, #68]
  38d428:	e885000f 	stm	r5, {r0, r1, r2, r3}
  38d42c:	edcd6a15 	fsts	s13, [sp, #84]
  38d430:	ed8d7a13 	fsts	s14, [sp, #76]
  38d434:	e1a0400d 	mov	r4, sp
  38d438:	e897000f 	ldm	r7, {r0, r1, r2, r3}
  38d43c:	e888000f 	stm	r8, {r0, r1, r2, r3}
  38d440:	e89a000f 	ldm	sl, {r0, r1, r2, r3}
  38d444:	e889000f 	stm	r9, {r0, r1, r2, r3}
  38d448:	eddd7a0c 	flds	s15, [sp, #48]
  38d44c:	edcc7a00 	fsts	s15, [ip]
  38d450:	e89b000f 	ldm	fp, {r0, r1, r2, r3}
  38d454:	eddd7a08 	flds	s15, [sp, #32]
  38d458:	edcc7a04 	fsts	s15, [ip, #16]
  38d45c:	eddd7a04 	flds	s15, [sp, #16]
  38d460:	edcc7a08 	fsts	s15, [ip, #32]
  38d464:	eddd7a0d 	flds	s15, [sp, #52]
  38d468:	edcc7a01 	fsts	s15, [ip, #4]
  38d46c:	eddd7a09 	flds	s15, [sp, #36]
  38d470:	edcc7a05 	fsts	s15, [ip, #20]
  38d474:	e884000f 	stm	r4, {r0, r1, r2, r3}
  38d478:	eddd7a00 	flds	s15, [sp]
  38d47c:	edcc7a0c 	fsts	s15, [ip, #48]
  38d480:	e1a0000c 	mov	r0, ip
  38d484:	eddd7a05 	flds	s15, [sp, #20]
  38d488:	edcc7a09 	fsts	s15, [ip, #36]
  38d48c:	eddd7a01 	flds	s15, [sp, #4]
  38d490:	edcc7a0d 	fsts	s15, [ip, #52]
  38d494:	eddd7a0e 	flds	s15, [sp, #56]
  38d498:	edcc7a02 	fsts	s15, [ip, #8]
  38d49c:	eddd7a0a 	flds	s15, [sp, #40]
  38d4a0:	edcc7a06 	fsts	s15, [ip, #24]
  38d4a4:	eddd7a06 	flds	s15, [sp, #24]
  38d4a8:	edcc7a0a 	fsts	s15, [ip, #40]
  38d4ac:	eddd7a02 	flds	s15, [sp, #8]
  38d4b0:	edcc7a0e 	fsts	s15, [ip, #56]
  38d4b4:	eddd7a0f 	flds	s15, [sp, #60]
  38d4b8:	edcc7a03 	fsts	s15, [ip, #12]
  38d4bc:	eddd7a0b 	flds	s15, [sp, #44]
  38d4c0:	edcc7a07 	fsts	s15, [ip, #28]
  38d4c4:	eddd7a07 	flds	s15, [sp, #28]
  38d4c8:	edcc7a0b 	fsts	s15, [ip, #44]
  38d4cc:	eddd7a03 	flds	s15, [sp, #12]
  38d4d0:	edcc7a0f 	fsts	s15, [ip, #60]
  38d4d4:	e28dd080 	add	sp, sp, #128	; 0x80
  38d4d8:	e8bd0ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp}
  38d4dc:	e12fff1e 	bx	lr
  38d4e0:	00000000 	.word	0x00000000
