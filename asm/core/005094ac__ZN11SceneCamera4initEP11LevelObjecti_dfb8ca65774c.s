/* _ZN11SceneCamera4initEP11LevelObjecti
 * SceneCamera::init(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1108
 * Address: 0x005094ac  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1108
 * Status: analysis listing
 */

005094ac <_ZN11SceneCamera4initEP11LevelObjecti>:
  5094ac:	e3510000 	cmp	r1, #0	; 0x0
  5094b0:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  5094b4:	e1a04000 	mov	r4, r0
  5094b8:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5094bc:	0a000007 	beq	5094e0 <_ZN11SceneCamera4initEP11LevelObjecti+0x34>
  5094c0:	e591304c 	ldr	r3, [r1, #76]
  5094c4:	e3a06002 	mov	r6, #2	; 0x2
  5094c8:	e3a07000 	mov	r7, #0	; 0x0
  5094cc:	e1c381d8 	ldrd	r8, [r3, #24]
  5094d0:	e0082006 	and	r2, r8, r6
  5094d4:	e0093007 	and	r3, r9, r7
  5094d8:	e1920003 	orrs	r0, r2, r3
  5094dc:	1a000032 	bne	5095ac <_ZN11SceneCamera4initEP11LevelObjecti+0x100>
  5094e0:	e1a00004 	mov	r0, r4
  5094e4:	e3a02000 	mov	r2, #0	; 0x0
  5094e8:	ebffdec9 	bl	501014 <_ZN6Camera4initEP11LevelObjecti>
  5094ec:	e5943004 	ldr	r3, [r4, #4]
  5094f0:	e3530000 	cmp	r3, #0	; 0x0
  5094f4:	0a00002a 	beq	5095a4 <_ZN11SceneCamera4initEP11LevelObjecti+0xf8>
  5094f8:	e5933024 	ldr	r3, [r3, #36]
  5094fc:	e28d501c 	add	r5, sp, #28	; 0x1c
  509500:	e1a00003 	mov	r0, r3
  509504:	e5933000 	ldr	r3, [r3]
  509508:	e1a0e00f 	mov	lr, pc
  50950c:	e593f09c 	ldr	pc, [r3, #156]
  509510:	e5943048 	ldr	r3, [r4, #72]
  509514:	e2841048 	add	r1, r4, #72	; 0x48
  509518:	e1a06000 	mov	r6, r0
  50951c:	e1a00005 	mov	r0, r5
  509520:	e1a0e00f 	mov	lr, pc
  509524:	e593f06c 	ldr	pc, [r3, #108]
  509528:	e1a01006 	mov	r1, r6
  50952c:	e1a02005 	mov	r2, r5
  509530:	e28d0010 	add	r0, sp, #16	; 0x10
  509534:	ebf9ff63 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  509538:	e5943004 	ldr	r3, [r4, #4]
  50953c:	eddd7a04 	flds	s15, [sp, #16]
  509540:	edc47a38 	fsts	s15, [r4, #224]
  509544:	eddd7a05 	flds	s15, [sp, #20]
  509548:	edc47a39 	fsts	s15, [r4, #228]
  50954c:	eddd7a06 	flds	s15, [sp, #24]
  509550:	edc47a3a 	fsts	s15, [r4, #232]
  509554:	e5933024 	ldr	r3, [r3, #36]
  509558:	e1a00003 	mov	r0, r3
  50955c:	e5933000 	ldr	r3, [r3]
  509560:	e1a0e00f 	mov	lr, pc
  509564:	e593f09c 	ldr	pc, [r3, #156]
  509568:	e28420d4 	add	r2, r4, #212	; 0xd4
  50956c:	e1a01000 	mov	r1, r0
  509570:	e28d0004 	add	r0, sp, #4	; 0x4
  509574:	ebf9ff53 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  509578:	eddd7a01 	flds	s15, [sp, #4]
  50957c:	edc47a3b 	fsts	s15, [r4, #236]
  509580:	e1a00004 	mov	r0, r4
  509584:	eddd7a02 	flds	s15, [sp, #8]
  509588:	edc47a3c 	fsts	s15, [r4, #240]
  50958c:	eddd7a03 	flds	s15, [sp, #12]
  509590:	e5943000 	ldr	r3, [r4]
  509594:	edc47a3d 	fsts	s15, [r4, #244]
  509598:	e3a01000 	mov	r1, #0	; 0x0
  50959c:	e1a0e00f 	mov	lr, pc
  5095a0:	e593f018 	ldr	pc, [r3, #24]
  5095a4:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5095a8:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  5095ac:	e5913884 	ldr	r3, [r1, #2180]
  5095b0:	e3530000 	cmp	r3, #0	; 0x0
  5095b4:	0affffc9 	beq	5094e0 <_ZN11SceneCamera4initEP11LevelObjecti+0x34>
  5095b8:	e30038b8 	movw	r3, #2232	; 0x8b8
  5095bc:	e3a06c01 	mov	r6, #256	; 0x100
  5095c0:	e3a07000 	mov	r7, #0	; 0x0
  5095c4:	e18180d3 	ldrd	r8, [r1, r3]
  5095c8:	e0082006 	and	r2, r8, r6
  5095cc:	e0093007 	and	r3, r9, r7
  5095d0:	e3520c01 	cmp	r2, #256	; 0x100
  5095d4:	1affffc1 	bne	5094e0 <_ZN11SceneCamera4initEP11LevelObjecti+0x34>
  5095d8:	e3530000 	cmp	r3, #0	; 0x0
  5095dc:	1affffbf 	bne	5094e0 <_ZN11SceneCamera4initEP11LevelObjecti+0x34>
  5095e0:	e1a00001 	mov	r0, r1
  5095e4:	e5913000 	ldr	r3, [r1]
  5095e8:	e1a0e00f 	mov	lr, pc
  5095ec:	e593f140 	ldr	pc, [r3, #320]
  5095f0:	e1a01000 	mov	r1, r0
  5095f4:	eaffffb9 	b	5094e0 <_ZN11SceneCamera4initEP11LevelObjecti+0x34>
