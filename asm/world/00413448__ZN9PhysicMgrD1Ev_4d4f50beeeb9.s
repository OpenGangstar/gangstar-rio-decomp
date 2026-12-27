/* _ZN9PhysicMgrD1Ev
 * PhysicMgr::~PhysicMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32013
 * Address: 0x00413448  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32013
 * Status: analysis listing
 */

00413448 <_ZN9PhysicMgrD1Ev>:
  413448:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  41344c:	e1a08000 	mov	r8, r0
  413450:	e590002c 	ldr	r0, [r0, #44]
  413454:	e3500000 	cmp	r0, #0	; 0x0
  413458:	0a000001 	beq	413464 <_ZN9PhysicMgrD1Ev+0x1c>
  41345c:	e3a01000 	mov	r1, #0	; 0x0
  413460:	ebfde3c6 	bl	38c380 <_Z10CustomFreePvi>
  413464:	e5980020 	ldr	r0, [r8, #32]
  413468:	e3500000 	cmp	r0, #0	; 0x0
  41346c:	0a000001 	beq	413478 <_ZN9PhysicMgrD1Ev+0x30>
  413470:	e3a01000 	mov	r1, #0	; 0x0
  413474:	ebfde3c1 	bl	38c380 <_Z10CustomFreePvi>
  413478:	e598600c 	ldr	r6, [r8, #12]
  41347c:	e598a010 	ldr	sl, [r8, #16]
  413480:	e156000a 	cmp	r6, sl
  413484:	0a000020 	beq	41350c <_ZN9PhysicMgrD1Ev+0xc4>
  413488:	e5960014 	ldr	r0, [r6, #20]
  41348c:	e3500000 	cmp	r0, #0	; 0x0
  413490:	0a000001 	beq	41349c <_ZN9PhysicMgrD1Ev+0x54>
  413494:	e3a01000 	mov	r1, #0	; 0x0
  413498:	ebfde3b8 	bl	38c380 <_Z10CustomFreePvi>
  41349c:	e5964008 	ldr	r4, [r6, #8]
  4134a0:	e2867008 	add	r7, r6, #8	; 0x8
  4134a4:	e596500c 	ldr	r5, [r6, #12]
  4134a8:	e1540005 	cmp	r4, r5
  4134ac:	0a00000e 	beq	4134ec <_ZN9PhysicMgrD1Ev+0xa4>
  4134b0:	e594300c 	ldr	r3, [r4, #12]
  4134b4:	e3a01000 	mov	r1, #0	; 0x0
  4134b8:	e1530001 	cmp	r3, r1
  4134bc:	e1a00003 	mov	r0, r3
  4134c0:	0a000000 	beq	4134c8 <_ZN9PhysicMgrD1Ev+0x80>
  4134c4:	ebfde3ad 	bl	38c380 <_Z10CustomFreePvi>
  4134c8:	e5943000 	ldr	r3, [r4]
  4134cc:	e3a01000 	mov	r1, #0	; 0x0
  4134d0:	e284401c 	add	r4, r4, #28	; 0x1c
  4134d4:	e1530001 	cmp	r3, r1
  4134d8:	e1a00003 	mov	r0, r3
  4134dc:	0a000000 	beq	4134e4 <_ZN9PhysicMgrD1Ev+0x9c>
  4134e0:	ebfde3a6 	bl	38c380 <_Z10CustomFreePvi>
  4134e4:	e1550004 	cmp	r5, r4
  4134e8:	1afffff0 	bne	4134b0 <_ZN9PhysicMgrD1Ev+0x68>
  4134ec:	e5970000 	ldr	r0, [r7]
  4134f0:	e3500000 	cmp	r0, #0	; 0x0
  4134f4:	0a000001 	beq	413500 <_ZN9PhysicMgrD1Ev+0xb8>
  4134f8:	e3a01000 	mov	r1, #0	; 0x0
  4134fc:	ebfde39f 	bl	38c380 <_Z10CustomFreePvi>
  413500:	e2866024 	add	r6, r6, #36	; 0x24
  413504:	e15a0006 	cmp	sl, r6
  413508:	1affffde 	bne	413488 <_ZN9PhysicMgrD1Ev+0x40>
  41350c:	e598000c 	ldr	r0, [r8, #12]
  413510:	e3500000 	cmp	r0, #0	; 0x0
  413514:	0a000001 	beq	413520 <_ZN9PhysicMgrD1Ev+0xd8>
  413518:	e3a01000 	mov	r1, #0	; 0x0
  41351c:	ebfde397 	bl	38c380 <_Z10CustomFreePvi>
  413520:	e8980060 	ldm	r8, {r5, r6}
  413524:	e1550006 	cmp	r5, r6
  413528:	0a00000a 	beq	413558 <_ZN9PhysicMgrD1Ev+0x110>
  41352c:	e5950000 	ldr	r0, [r5]
  413530:	e1500005 	cmp	r0, r5
  413534:	0a000004 	beq	41354c <_ZN9PhysicMgrD1Ev+0x104>
  413538:	e5904000 	ldr	r4, [r0]
  41353c:	ebfde448 	bl	38c664 <_ZdlPv>
  413540:	e1540005 	cmp	r4, r5
  413544:	e1a00004 	mov	r0, r4
  413548:	1afffffa 	bne	413538 <_ZN9PhysicMgrD1Ev+0xf0>
  41354c:	e2855018 	add	r5, r5, #24	; 0x18
  413550:	e1560005 	cmp	r6, r5
  413554:	1afffff4 	bne	41352c <_ZN9PhysicMgrD1Ev+0xe4>
  413558:	e5980000 	ldr	r0, [r8]
  41355c:	e3500000 	cmp	r0, #0	; 0x0
  413560:	0a000001 	beq	41356c <_ZN9PhysicMgrD1Ev+0x124>
  413564:	e3a01000 	mov	r1, #0	; 0x0
  413568:	ebfde384 	bl	38c380 <_Z10CustomFreePvi>
  41356c:	e1a00008 	mov	r0, r8
  413570:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
