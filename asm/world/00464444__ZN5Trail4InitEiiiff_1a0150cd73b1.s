/* _ZN5Trail4InitEiiiff
 * Trail::Init(int, int, int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31441
 * Address: 0x00464444  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail; source candidate from embedded path
 * Source file candidate: Trail.cpp
 * Section: .text
 * Alias symbol indices: 31441
 * Status: analysis listing
 */

00464444 <_ZN5Trail4InitEiiiff>:
  464444:	e92d4070 	push	{r4, r5, r6, lr}
  464448:	eddd7a05 	flds	s15, [sp, #20]
  46444c:	ee677aa7 	fmuls	s15, s15, s15
  464450:	e1a04001 	mov	r4, r1
  464454:	e59d1010 	ldr	r1, [sp, #16]
  464458:	e580200c 	str	r2, [r0, #12]
  46445c:	e1a05000 	mov	r5, r0
  464460:	e5803004 	str	r3, [r0, #4]
  464464:	edc07a0f 	fsts	s15, [r0, #60]
  464468:	eb000032 	bl	464538 <_ZN5Trail15SetSegmentWidthEf>
  46446c:	e2442001 	sub	r2, r4, #1	; 0x1
  464470:	e1a00284 	lsl	r0, r4, #5
  464474:	e5852014 	str	r2, [r5, #20]
  464478:	e1a03082 	lsl	r3, r2, #1
  46447c:	e5854010 	str	r4, [r5, #16]
  464480:	e0831102 	add	r1, r3, r2, lsl #2
  464484:	e5851020 	str	r1, [r5, #32]
  464488:	e59f10a4 	ldr	r1, [pc, #164]	; 464534 <_ZN5Trail4InitEiiiff+0xf0>
  46448c:	e0400104 	sub	r0, r0, r4, lsl #2
  464490:	e5853018 	str	r3, [r5, #24]
  464494:	e3a02038 	mov	r2, #56	; 0x38
  464498:	e1a03084 	lsl	r3, r4, #1
  46449c:	e08f1001 	add	r1, pc, r1
  4644a0:	e585301c 	str	r3, [r5, #28]
  4644a4:	e3a03002 	mov	r3, #2	; 0x2
  4644a8:	ebfc9f7f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4644ac:	e3540000 	cmp	r4, #0	; 0x0
  4644b0:	0a00000e 	beq	4644f0 <_ZN5Trail4InitEiiiff+0xac>
  4644b4:	e3a02000 	mov	r2, #0	; 0x0
  4644b8:	e1a03000 	mov	r3, r0
  4644bc:	e1a01002 	mov	r1, r2
  4644c0:	eddf7a1a 	flds	s15, [pc, #104]
  4644c4:	e2822001 	add	r2, r2, #1	; 0x1
  4644c8:	edc37a00 	fsts	s15, [r3]
  4644cc:	e1540002 	cmp	r4, r2
  4644d0:	edc37a01 	fsts	s15, [r3, #4]
  4644d4:	edc37a02 	fsts	s15, [r3, #8]
  4644d8:	edc37a03 	fsts	s15, [r3, #12]
  4644dc:	edc37a04 	fsts	s15, [r3, #16]
  4644e0:	edc37a05 	fsts	s15, [r3, #20]
  4644e4:	e5831018 	str	r1, [r3, #24]
  4644e8:	e283301c 	add	r3, r3, #28	; 0x1c
  4644ec:	1afffff4 	bne	4644c4 <_ZN5Trail4InitEiiiff+0x80>
  4644f0:	e5953054 	ldr	r3, [r5, #84]
  4644f4:	e3a02000 	mov	r2, #0	; 0x0
  4644f8:	e5850024 	str	r0, [r5, #36]
  4644fc:	e3530000 	cmp	r3, #0	; 0x0
  464500:	e5852054 	str	r2, [r5, #84]
  464504:	0a000003 	beq	464518 <_ZN5Trail4InitEiiiff+0xd4>
  464508:	e5932000 	ldr	r2, [r3]
  46450c:	e512000c 	ldr	r0, [r2, #-12]
  464510:	e0830000 	add	r0, r3, r0
  464514:	ebfc9430 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  464518:	e1a00005 	mov	r0, r5
  46451c:	e3a03000 	mov	r3, #0	; 0x0
  464520:	e5c53044 	strb	r3, [r5, #68]
  464524:	eb000005 	bl	464540 <_ZN5Trail19CreateMeshSceneNodeEv>
  464528:	e3a00001 	mov	r0, #1	; 0x1
  46452c:	e8bd8070 	pop	{r4, r5, r6, pc}
  464530:	00000000 	.word	0x00000000
  464534:	008d3664 	.word	0x008d3664
