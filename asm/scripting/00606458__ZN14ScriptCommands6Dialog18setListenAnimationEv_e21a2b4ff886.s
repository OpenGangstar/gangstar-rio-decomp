/* _ZN14ScriptCommands6Dialog18setListenAnimationEv
 * ScriptCommands::Dialog::setListenAnimation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34045
 * Address: 0x00606458  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34045
 * Status: analysis listing
 */

00606458 <_ZN14ScriptCommands6Dialog18setListenAnimationEv>:
  606458:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  60645c:	e5903004 	ldr	r3, [r0, #4]
  606460:	e24dd00c 	sub	sp, sp, #12	; 0xc
  606464:	e1a04000 	mov	r4, r0
  606468:	e5935018 	ldr	r5, [r3, #24]
  60646c:	e3550000 	cmp	r5, #0	; 0x0
  606470:	0a00001d 	beq	6064ec <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x94>
  606474:	e5d03065 	ldrb	r3, [r0, #101]
  606478:	e3530000 	cmp	r3, #0	; 0x0
  60647c:	1a00001a 	bne	6064ec <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x94>
  606480:	e30038b8 	movw	r3, #2232	; 0x8b8
  606484:	e18320d5 	ldrd	r2, [r3, r5]
  606488:	e2021001 	and	r1, r2, #1	; 0x1
  60648c:	e3510000 	cmp	r1, #0	; 0x0
  606490:	1a000015 	bne	6064ec <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x94>
  606494:	e5951884 	ldr	r1, [r5, #2180]
  606498:	e3510000 	cmp	r1, #0	; 0x0
  60649c:	0a000005 	beq	6064b8 <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x60>
  6064a0:	e3a06c01 	mov	r6, #256	; 0x100
  6064a4:	e3a07000 	mov	r7, #0	; 0x0
  6064a8:	e0020006 	and	r0, r2, r6
  6064ac:	e0031007 	and	r1, r3, r7
  6064b0:	e3500c01 	cmp	r0, #256	; 0x100
  6064b4:	0a000017 	beq	606518 <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0xc0>
  6064b8:	e1a00005 	mov	r0, r5
  6064bc:	ebfdf6d5 	bl	584018 <_ZN9Character21removeRandomAnimationEv>
  6064c0:	e5941010 	ldr	r1, [r4, #16]
  6064c4:	e3710001 	cmn	r1, #1	; 0x1
  6064c8:	0a000005 	beq	6064e4 <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x8c>
  6064cc:	e594c014 	ldr	ip, [r4, #20]
  6064d0:	e35c0000 	cmp	ip, #0	; 0x0
  6064d4:	0a000006 	beq	6064f4 <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x9c>
  6064d8:	e1a00005 	mov	r0, r5
  6064dc:	e26c2000 	rsb	r2, ip, #0	; 0x0
  6064e0:	ebfdf6f6 	bl	5840c0 <_ZN9Character18setRandomAnimationEii>
  6064e4:	e3a03001 	mov	r3, #1	; 0x1
  6064e8:	e5c43065 	strb	r3, [r4, #101]
  6064ec:	e28dd00c 	add	sp, sp, #12	; 0xc
  6064f0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  6064f4:	e58dc004 	str	ip, [sp, #4]
  6064f8:	e1a00005 	mov	r0, r5
  6064fc:	e59fc020 	ldr	ip, [pc, #32]	; 606524 <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0xcc>
  606500:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  606504:	e3a03f4b 	mov	r3, #300	; 0x12c
  606508:	e79fc00c 	ldr	ip, [pc, ip]
  60650c:	e58dc000 	str	ip, [sp]
  606510:	ebfdc35a 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  606514:	eafffff2 	b	6064e4 <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x8c>
  606518:	e3510000 	cmp	r1, #0	; 0x0
  60651c:	0afffff2 	beq	6064ec <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x94>
  606520:	eaffffe4 	b	6064b8 <_ZN14ScriptCommands6Dialog18setListenAnimationEv+0x60>
  606524:	008812dc 	.word	0x008812dc
