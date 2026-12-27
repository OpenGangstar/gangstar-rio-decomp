/* _ZN4Moto12startDrivingEv
 * Moto::startDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28353
 * Address: 0x004f6444  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 28353
 * Status: analysis listing
 */

004f6444 <_ZN4Moto12startDrivingEv>:
  4f6444:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4f6448:	e1a05000 	mov	r5, r0
  4f644c:	eb04a571 	bl	61fa18 <_ZN7Vehicle12startDrivingEv>
  4f6450:	ebfdaa91 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4f6454:	e59f411c 	ldr	r4, [pc, #284]	; 4f6578 <_ZN4Moto12startDrivingEv+0x134>
  4f6458:	e08f4004 	add	r4, pc, r4
  4f645c:	e5903000 	ldr	r3, [r0]
  4f6460:	e3130001 	tst	r3, #1	; 0x1
  4f6464:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4f6468:	e59f610c 	ldr	r6, [pc, #268]	; 4f657c <_ZN4Moto12startDrivingEv+0x138>
  4f646c:	e7943006 	ldr	r3, [r4, r6]
  4f6470:	e5d33000 	ldrb	r3, [r3]
  4f6474:	e3530000 	cmp	r3, #0	; 0x0
  4f6478:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  4f647c:	ebfa69e7 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4f6480:	eb018121 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  4f6484:	e3500000 	cmp	r0, #0	; 0x0
  4f6488:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  4f648c:	e59527d0 	ldr	r2, [r5, #2000]
  4f6490:	e59f30e8 	ldr	r3, [pc, #232]	; 4f6580 <_ZN4Moto12startDrivingEv+0x13c>
  4f6494:	e3520000 	cmp	r2, #0	; 0x0
  4f6498:	e7943003 	ldr	r3, [r4, r3]
  4f649c:	c59527dc 	ldrgt	r2, [r5, #2012]
  4f64a0:	e5933000 	ldr	r3, [r3]
  4f64a4:	c5920000 	ldrgt	r0, [r2]
  4f64a8:	e1530000 	cmp	r3, r0
  4f64ac:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  4f64b0:	e7943006 	ldr	r3, [r4, r6]
  4f64b4:	e3a02001 	mov	r2, #1	; 0x1
  4f64b8:	e5c32000 	strb	r2, [r3]
  4f64bc:	ebfa6952 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4f64c0:	e5903004 	ldr	r3, [r0, #4]
  4f64c4:	e3530000 	cmp	r3, #0	; 0x0
  4f64c8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4f64cc:	e59f30b0 	ldr	r3, [pc, #176]	; 4f6584 <_ZN4Moto12startDrivingEv+0x140>
  4f64d0:	e7943003 	ldr	r3, [r4, r3]
  4f64d4:	e5930000 	ldr	r0, [r3]
  4f64d8:	ebfa6d14 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  4f64dc:	e3500000 	cmp	r0, #0	; 0x0
  4f64e0:	1a000007 	bne	4f6504 <_ZN4Moto12startDrivingEv+0xc0>
  4f64e4:	e59f509c 	ldr	r5, [pc, #156]	; 4f6588 <_ZN4Moto12startDrivingEv+0x144>
  4f64e8:	e7943005 	ldr	r3, [r4, r5]
  4f64ec:	e5d36000 	ldrb	r6, [r3]
  4f64f0:	e3560000 	cmp	r6, #0	; 0x0
  4f64f4:	0a00000b 	beq	4f6528 <_ZN4Moto12startDrivingEv+0xe4>
  4f64f8:	e3a02000 	mov	r2, #0	; 0x0
  4f64fc:	e5c32000 	strb	r2, [r3]
  4f6500:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4f6504:	ebfa6940 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4f6508:	e59f5078 	ldr	r5, [pc, #120]	; 4f6588 <_ZN4Moto12startDrivingEv+0x144>
  4f650c:	e3a03000 	mov	r3, #0	; 0x0
  4f6510:	e3031132 	movw	r1, #12594	; 0x3132
  4f6514:	e3032288 	movw	r2, #12936	; 0x3288
  4f6518:	e5900004 	ldr	r0, [r0, #4]
  4f651c:	eb031f5f 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4f6520:	e7943005 	ldr	r3, [r4, r5]
  4f6524:	eafffff3 	b	4f64f8 <_ZN4Moto12startDrivingEv+0xb4>
  4f6528:	ebf9fb83 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  4f652c:	ebf9fbb2 	bl	3753fc <_ZNK3glf3App8isXperiaEv>
  4f6530:	e2507000 	subs	r7, r0, #0	; 0x0
  4f6534:	0a000007 	beq	4f6558 <_ZN4Moto12startDrivingEv+0x114>
  4f6538:	ebfa6933 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4f653c:	e1a03006 	mov	r3, r6
  4f6540:	e3031132 	movw	r1, #12594	; 0x3132
  4f6544:	e303226c 	movw	r2, #12908	; 0x326c
  4f6548:	e5900004 	ldr	r0, [r0, #4]
  4f654c:	eb031f53 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4f6550:	e7943005 	ldr	r3, [r4, r5]
  4f6554:	eaffffe7 	b	4f64f8 <_ZN4Moto12startDrivingEv+0xb4>
  4f6558:	ebfa692b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4f655c:	e1a03007 	mov	r3, r7
  4f6560:	e3031132 	movw	r1, #12594	; 0x3132
  4f6564:	e3032133 	movw	r2, #12595	; 0x3133
  4f6568:	e5900004 	ldr	r0, [r0, #4]
  4f656c:	eb031f4b 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4f6570:	e7943005 	ldr	r3, [r4, r5]
  4f6574:	eaffffdf 	b	4f64f8 <_ZN4Moto12startDrivingEv+0xb4>
  4f6578:	0098f04c 	.word	0x0098f04c
  4f657c:	00001d1c 	.word	0x00001d1c
  4f6580:	00003748 	.word	0x00003748
  4f6584:	000047e0 	.word	0x000047e0
  4f6588:	00003dc8 	.word	0x00003dc8
