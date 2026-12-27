/* _ZN11TrackingLog17AddEntryInterruptEv
 * TrackingLog::AddEntryInterrupt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34282
 * Address: 0x0055c508  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 34282
 * Status: analysis listing
 */

0055c508 <_ZN11TrackingLog17AddEntryInterruptEv>:
  55c508:	e59f308c 	ldr	r3, [pc, #140]	; 55c59c <_ZN11TrackingLog17AddEntryInterruptEv+0x94>
  55c50c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  55c510:	e59f5088 	ldr	r5, [pc, #136]	; 55c5a0 <_ZN11TrackingLog17AddEntryInterruptEv+0x98>
  55c514:	e08f3003 	add	r3, pc, r3
  55c518:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55c51c:	e28d1004 	add	r1, sp, #4	; 0x4
  55c520:	e3e04000 	mvn	r4, #0	; 0x0
  55c524:	e7935005 	ldr	r5, [r3, r5]
  55c528:	e3a07000 	mov	r7, #0	; 0x0
  55c52c:	e30233d4 	movw	r3, #9172	; 0x23d4
  55c530:	e58d4010 	str	r4, [sp, #16]
  55c534:	e58d3004 	str	r3, [sp, #4]
  55c538:	e285300c 	add	r3, r5, #12	; 0xc
  55c53c:	e58d4014 	str	r4, [sp, #20]
  55c540:	e58d700c 	str	r7, [sp, #12]
  55c544:	e58d3034 	str	r3, [sp, #52]
  55c548:	e58d4018 	str	r4, [sp, #24]
  55c54c:	e58d401c 	str	r4, [sp, #28]
  55c550:	e58d4020 	str	r4, [sp, #32]
  55c554:	e58d4024 	str	r4, [sp, #36]
  55c558:	e58d4028 	str	r4, [sp, #40]
  55c55c:	ebfffedb 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55c560:	e59d6034 	ldr	r6, [sp, #52]
  55c564:	e246600c 	sub	r6, r6, #12	; 0xc
  55c568:	e1560005 	cmp	r6, r5
  55c56c:	1a000001 	bne	55c578 <_ZN11TrackingLog17AddEntryInterruptEv+0x70>
  55c570:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55c574:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  55c578:	e1a01004 	mov	r1, r4
  55c57c:	e2860008 	add	r0, r6, #8	; 0x8
  55c580:	eb1c9e56 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55c584:	e1500007 	cmp	r0, r7
  55c588:	cafffff8 	bgt	55c570 <_ZN11TrackingLog17AddEntryInterruptEv+0x68>
  55c58c:	e1a00006 	mov	r0, r6
  55c590:	e1a01007 	mov	r1, r7
  55c594:	ebf8bf79 	bl	38c380 <_Z10CustomFreePvi>
  55c598:	eafffff4 	b	55c570 <_ZN11TrackingLog17AddEntryInterruptEv+0x68>
  55c59c:	00928f90 	.word	0x00928f90
  55c5a0:	000041b8 	.word	0x000041b8
