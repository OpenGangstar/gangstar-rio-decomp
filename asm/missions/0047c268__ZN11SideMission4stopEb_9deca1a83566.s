/* _ZN11SideMission4stopEb
 * SideMission::stop(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19913
 * Address: 0x0047c268  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19913
 * Status: analysis listing
 */

0047c268 <_ZN11SideMission4stopEb>:
  47c268:	e92d4030 	push	{r4, r5, lr}
  47c26c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  47c270:	e1a04001 	mov	r4, r1
  47c274:	e1a05000 	mov	r5, r0
  47c278:	eb000165 	bl	47c814 <_ZN11SideMission10inProgressEv>
  47c27c:	e3500000 	cmp	r0, #0	; 0x0
  47c280:	0a00001a 	beq	47c2f0 <_ZN11SideMission4stopEb+0x88>
  47c284:	e3540000 	cmp	r4, #0	; 0x0
  47c288:	1a00001a 	bne	47c2f8 <_ZN11SideMission4stopEb+0x90>
  47c28c:	ebfc5263 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  47c290:	e3a04000 	mov	r4, #0	; 0x0
  47c294:	eb036b62 	bl	557024 <_ZN13ScriptManager19unlockFrozenScriptsEv>
  47c298:	e30d38f1 	movw	r3, #55537	; 0xd8f1
  47c29c:	eddf7a1a 	flds	s15, [pc, #104]
  47c2a0:	e34f3fff 	movt	r3, #65535	; 0xffff
  47c2a4:	e1a00005 	mov	r0, r5
  47c2a8:	e585300c 	str	r3, [r5, #12]
  47c2ac:	edc57a04 	fsts	s15, [r5, #16]
  47c2b0:	e5953000 	ldr	r3, [r5]
  47c2b4:	e5854004 	str	r4, [r5, #4]
  47c2b8:	e5854008 	str	r4, [r5, #8]
  47c2bc:	e1a0e00f 	mov	lr, pc
  47c2c0:	e593f010 	ldr	pc, [r3, #16]
  47c2c4:	ebfc51d0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47c2c8:	e5903004 	ldr	r3, [r0, #4]
  47c2cc:	e1530004 	cmp	r3, r4
  47c2d0:	0a000006 	beq	47c2f0 <_ZN11SideMission4stopEb+0x88>
  47c2d4:	ebfc51cc 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47c2d8:	e1a01004 	mov	r1, r4
  47c2dc:	e1a02004 	mov	r2, r4
  47c2e0:	e1a03004 	mov	r3, r4
  47c2e4:	e5900004 	ldr	r0, [r0, #4]
  47c2e8:	e58d4000 	str	r4, [sp]
  47c2ec:	eb050437 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  47c2f0:	e28dd00c 	add	sp, sp, #12	; 0xc
  47c2f4:	e8bd8030 	pop	{r4, r5, pc}
  47c2f8:	ebfc39fe 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  47c2fc:	e30310d9 	movw	r1, #12505	; 0x30d9
  47c300:	e3002bb8 	movw	r2, #3000	; 0xbb8
  47c304:	ebfea282 	bl	424d14 <_ZN11CHudManager10setMessageEii>
  47c308:	eaffffdf 	b	47c28c <_ZN11SideMission4stopEb+0x24>
  47c30c:	00000000 	.word	0x00000000
