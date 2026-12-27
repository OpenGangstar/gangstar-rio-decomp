/* _ZN11CHudManager15setThrottleModeENS_12ThrottleModeE
 * CHudManager::setThrottleMode(CHudManager::ThrottleMode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11023
 * Address: 0x0041f55c  Size: 0x160
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 11023
 * Status: analysis listing
 */

0041f55c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE>:
  41f55c:	e3510807 	cmp	r1, #458752	; 0x70000
  41f560:	e92d4fd0 	push	{r4, r6, r7, r8, r9, sl, fp, lr}
  41f564:	e1a04000 	mov	r4, r0
  41f568:	0a000032 	beq	41f638 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0xdc>
  41f56c:	e3003008 	movw	r3, #8	; 0x8
  41f570:	e3403030 	movt	r3, #48	; 0x30
  41f574:	e1510003 	cmp	r1, r3
  41f578:	0a000014 	beq	41f5d0 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x74>
  41f57c:	e30c3004 	movw	r3, #49156	; 0xc004
  41f580:	e1510003 	cmp	r1, r3
  41f584:	0a000011 	beq	41f5d0 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x74>
  41f588:	e594300c 	ldr	r3, [r4, #12]
  41f58c:	e1a00003 	mov	r0, r3
  41f590:	e5933000 	ldr	r3, [r3]
  41f594:	e1a0e00f 	mov	lr, pc
  41f598:	e593f008 	ldr	pc, [r3, #8]
  41f59c:	e3500000 	cmp	r0, #0	; 0x0
  41f5a0:	08bd8fd0 	popeq	{r4, r6, r7, r8, r9, sl, fp, pc}
  41f5a4:	e594300c 	ldr	r3, [r4, #12]
  41f5a8:	e1a00003 	mov	r0, r3
  41f5ac:	e5933000 	ldr	r3, [r3]
  41f5b0:	e1a0e00f 	mov	lr, pc
  41f5b4:	e593f004 	ldr	pc, [r3, #4]
  41f5b8:	e594300c 	ldr	r3, [r4, #12]
  41f5bc:	e1a00003 	mov	r0, r3
  41f5c0:	e5933000 	ldr	r3, [r3]
  41f5c4:	e1a0e00f 	mov	lr, pc
  41f5c8:	e593f000 	ldr	pc, [r3]
  41f5cc:	e8bd8fd0 	pop	{r4, r6, r7, r8, r9, sl, fp, pc}
  41f5d0:	e594100c 	ldr	r1, [r4, #12]
  41f5d4:	e3a08502 	mov	r8, #8388608	; 0x800000
  41f5d8:	e3a09000 	mov	r9, #0	; 0x0
  41f5dc:	e1c160d8 	ldrd	r6, [r1, #8]
  41f5e0:	e0062008 	and	r2, r6, r8
  41f5e4:	e0073009 	and	r3, r7, r9
  41f5e8:	e1920003 	orrs	r0, r2, r3
  41f5ec:	0a000022 	beq	41f67c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x120>
  41f5f0:	e300a008 	movw	sl, #8	; 0x8
  41f5f4:	e3a0b000 	mov	fp, #0	; 0x0
  41f5f8:	e340a030 	movt	sl, #48	; 0x30
  41f5fc:	e187900b 	orr	r9, r7, fp
  41f600:	e186800a 	orr	r8, r6, sl
  41f604:	e1c180f8 	strd	r8, [r1, #8]
  41f608:	e594200c 	ldr	r2, [r4, #12]
  41f60c:	e3036ffb 	movw	r6, #16379	; 0x3ffb
  41f610:	e3003008 	movw	r3, #8	; 0x8
  41f614:	e34f6ff8 	movt	r6, #65528	; 0xfff8
  41f618:	e3e07000 	mvn	r7, #0	; 0x0
  41f61c:	e3403030 	movt	r3, #48	; 0x30
  41f620:	e1c280d8 	ldrd	r8, [r2, #8]
  41f624:	e0080006 	and	r0, r8, r6
  41f628:	e0091007 	and	r1, r9, r7
  41f62c:	e1c200f8 	strd	r0, [r2, #8]
  41f630:	e5843024 	str	r3, [r4, #36]
  41f634:	eaffffd3 	b	41f588 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x2c>
  41f638:	e590300c 	ldr	r3, [r0, #12]
  41f63c:	e3a08807 	mov	r8, #458752	; 0x70000
  41f640:	e3a09000 	mov	r9, #0	; 0x0
  41f644:	e1c3a0d8 	ldrd	sl, [r3, #8]
  41f648:	e18a6008 	orr	r6, sl, r8
  41f64c:	e18b7009 	orr	r7, fp, r9
  41f650:	e1c360f8 	strd	r6, [r3, #8]
  41f654:	e3038ff3 	movw	r8, #16371	; 0x3ff3
  41f658:	e590300c 	ldr	r3, [r0, #12]
  41f65c:	e34f8fcf 	movt	r8, #65487	; 0xffcf
  41f660:	e3e09000 	mvn	r9, #0	; 0x0
  41f664:	e1c3a0d8 	ldrd	sl, [r3, #8]
  41f668:	e00a6008 	and	r6, sl, r8
  41f66c:	e00b7009 	and	r7, fp, r9
  41f670:	e1c360f8 	strd	r6, [r3, #8]
  41f674:	e5801024 	str	r1, [r0, #36]
  41f678:	eaffffc2 	b	41f588 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x2c>
  41f67c:	e30c8004 	movw	r8, #49156	; 0xc004
  41f680:	e3a09000 	mov	r9, #0	; 0x0
  41f684:	e1873009 	orr	r3, r7, r9
  41f688:	e1862008 	orr	r2, r6, r8
  41f68c:	e1c120f8 	strd	r2, [r1, #8]
  41f690:	e30f6ff7 	movw	r6, #65527	; 0xfff7
  41f694:	e594300c 	ldr	r3, [r4, #12]
  41f698:	e34f6fc8 	movt	r6, #65480	; 0xffc8
  41f69c:	e3e07000 	mvn	r7, #0	; 0x0
  41f6a0:	e1c380d8 	ldrd	r8, [r3, #8]
  41f6a4:	e0080006 	and	r0, r8, r6
  41f6a8:	e0091007 	and	r1, r9, r7
  41f6ac:	e1c300f8 	strd	r0, [r3, #8]
  41f6b0:	e30c3004 	movw	r3, #49156	; 0xc004
  41f6b4:	e5843024 	str	r3, [r4, #36]
  41f6b8:	eaffffb2 	b	41f588 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x2c>
