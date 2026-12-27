/* _ZN15TaxiSideMission5beginEN6glitch4core8vector3dIfEEiRiRf
 * TaxiSideMission::begin(glitch::core::vector3d<float>, int, int&, float&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16211
 * Address: 0x0047d3a0  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:TaxiSideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16211
 * Status: analysis listing
 */

0047d3a0 <_ZN15TaxiSideMission5beginEN6glitch4core8vector3dIfEEiRiRf>:
  47d3a0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  47d3a4:	e1a04000 	mov	r4, r0
  47d3a8:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  47d3ac:	e5802008 	str	r2, [r0, #8]
  47d3b0:	e1a05001 	mov	r5, r1
  47d3b4:	e3a06001 	mov	r6, #1	; 0x1
  47d3b8:	e1a07003 	mov	r7, r3
  47d3bc:	e5c4601c 	strb	r6, [r4, #28]
  47d3c0:	e28d0034 	add	r0, sp, #52	; 0x34
  47d3c4:	e28d1030 	add	r1, sp, #48	; 0x30
  47d3c8:	e3a03f4b 	mov	r3, #300	; 0x12c
  47d3cc:	e3a0ce19 	mov	ip, #400	; 0x190
  47d3d0:	e58dc000 	str	ip, [sp]
  47d3d4:	e3a0cf96 	mov	ip, #600	; 0x258
  47d3d8:	e58dc004 	str	ip, [sp, #4]
  47d3dc:	e3a0cfaf 	mov	ip, #700	; 0x2bc
  47d3e0:	e58dc008 	str	ip, [sp, #8]
  47d3e4:	ebfffaec 	bl	47bf9c <_ZN11SideMission8getRangeERfS0_iiiii>
  47d3e8:	e59d2034 	ldr	r2, [sp, #52]
  47d3ec:	e28d101c 	add	r1, sp, #28	; 0x1c
  47d3f0:	e59d3030 	ldr	r3, [sp, #48]
  47d3f4:	e3a00085 	mov	r0, #133	; 0x85
  47d3f8:	e58d6000 	str	r6, [sp]
  47d3fc:	e28dc02c 	add	ip, sp, #44	; 0x2c
  47d400:	edd57a02 	flds	s15, [r5, #8]
  47d404:	e3e06000 	mvn	r6, #0	; 0x0
  47d408:	edcd7a09 	fsts	s15, [sp, #36]
  47d40c:	e58d602c 	str	r6, [sp, #44]
  47d410:	edd57a00 	flds	s15, [r5]
  47d414:	edcd7a07 	fsts	s15, [sp, #28]
  47d418:	edd57a01 	flds	s15, [r5, #4]
  47d41c:	e58dc004 	str	ip, [sp, #4]
  47d420:	edcd7a08 	fsts	s15, [sp, #32]
  47d424:	ebfff892 	bl	47b674 <_ZN11SideMission13addCheckpointEiN6glitch4core8vector3dIfEEfftR11TriangleUID>
  47d428:	e28d5010 	add	r5, sp, #16	; 0x10
  47d42c:	e1a03000 	mov	r3, r0
  47d430:	e5840028 	str	r0, [r4, #40]
  47d434:	e1a01000 	mov	r1, r0
  47d438:	e1a00005 	mov	r0, r5
  47d43c:	e5933000 	ldr	r3, [r3]
  47d440:	e1a0e00f 	mov	lr, pc
  47d444:	e593f06c 	ldr	pc, [r3, #108]
  47d448:	e59de02c 	ldr	lr, [sp, #44]
  47d44c:	e28dc038 	add	ip, sp, #56	; 0x38
  47d450:	e1a03005 	mov	r3, r5
  47d454:	e1a01006 	mov	r1, r6
  47d458:	e1a00004 	mov	r0, r4
  47d45c:	e52ce010 	str	lr, [ip, #-16]!
  47d460:	e1a02006 	mov	r2, r6
  47d464:	e58dc000 	str	ip, [sp]
  47d468:	ebfffb2f 	bl	47c12c <_ZN11SideMission6addNPCEiiN6glitch4core8vector3dIfEE11TriangleUID>
  47d46c:	e30d38f1 	movw	r3, #55537	; 0xd8f1
  47d470:	eddf7a07 	flds	s15, [pc, #28]
  47d474:	e34f3fff 	movt	r3, #65535	; 0xffff
  47d478:	e5873000 	str	r3, [r7]
  47d47c:	e59d3050 	ldr	r3, [sp, #80]
  47d480:	edc37a00 	fsts	s15, [r3]
  47d484:	e3a03000 	mov	r3, #0	; 0x0
  47d488:	e5843020 	str	r3, [r4, #32]
  47d48c:	e28dd03c 	add	sp, sp, #60	; 0x3c
  47d490:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  47d494:	00000000 	.word	0x00000000
