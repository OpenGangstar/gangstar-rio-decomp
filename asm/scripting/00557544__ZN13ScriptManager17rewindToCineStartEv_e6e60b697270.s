/* _ZN13ScriptManager17rewindToCineStartEv
 * ScriptManager::rewindToCineStart()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33553
 * Address: 0x00557544  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 33553
 * Status: analysis listing
 */

00557544 <_ZN13ScriptManager17rewindToCineStartEv>:
  557544:	e59f20cc 	ldr	r2, [pc, #204]	; 557618 <_ZN13ScriptManager17rewindToCineStartEv+0xd4>
  557548:	e30f3c19 	movw	r3, #64537	; 0xfc19
  55754c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  557550:	e79f2002 	ldr	r2, [pc, r2]
  557554:	e34f3fff 	movt	r3, #65535	; 0xffff
  557558:	e1a05000 	mov	r5, r0
  55755c:	e5823000 	str	r3, [r2]
  557560:	e59f20b4 	ldr	r2, [pc, #180]	; 55761c <_ZN13ScriptManager17rewindToCineStartEv+0xd8>
  557564:	e79f2002 	ldr	r2, [pc, r2]
  557568:	e5823000 	str	r3, [r2]
  55756c:	e59f30ac 	ldr	r3, [pc, #172]	; 557620 <_ZN13ScriptManager17rewindToCineStartEv+0xdc>
  557570:	e5902470 	ldr	r2, [r0, #1136]
  557574:	e79f3003 	ldr	r3, [pc, r3]
  557578:	e3520000 	cmp	r2, #0	; 0x0
  55757c:	e5933000 	ldr	r3, [r3]
  557580:	e5937c14 	ldr	r7, [r3, #3092]
  557584:	d8bd81f0 	pople	{r4, r5, r6, r7, r8, pc}
  557588:	e3a04000 	mov	r4, #0	; 0x0
  55758c:	ea000002 	b	55759c <_ZN13ScriptManager17rewindToCineStartEv+0x58>
  557590:	e2844001 	add	r4, r4, #1	; 0x1
  557594:	e1520004 	cmp	r2, r4
  557598:	da000019 	ble	557604 <_ZN13ScriptManager17rewindToCineStartEv+0xc0>
  55759c:	e5953458 	ldr	r3, [r5, #1112]
  5575a0:	e1a06104 	lsl	r6, r4, #2
  5575a4:	e7930104 	ldr	r0, [r3, r4, lsl #2]
  5575a8:	e5903024 	ldr	r3, [r0, #36]
  5575ac:	e1530007 	cmp	r3, r7
  5575b0:	1afffff6 	bne	557590 <_ZN13ScriptManager17rewindToCineStartEv+0x4c>
  5575b4:	e5d03028 	ldrb	r3, [r0, #40]
  5575b8:	e3530000 	cmp	r3, #0	; 0x0
  5575bc:	0afffff3 	beq	557590 <_ZN13ScriptManager17rewindToCineStartEv+0x4c>
  5575c0:	e590301c 	ldr	r3, [r0, #28]
  5575c4:	e3530002 	cmp	r3, #2	; 0x2
  5575c8:	0a00000e 	beq	557608 <_ZN13ScriptManager17rewindToCineStartEv+0xc4>
  5575cc:	e3530003 	cmp	r3, #3	; 0x3
  5575d0:	1affffee 	bne	557590 <_ZN13ScriptManager17rewindToCineStartEv+0x4c>
  5575d4:	e3a0106d 	mov	r1, #109	; 0x6d
  5575d8:	e3a02000 	mov	r2, #0	; 0x0
  5575dc:	ebfcaebf 	bl	4830e0 <_ZN6Script6rewindEib>
  5575e0:	e5953458 	ldr	r3, [r5, #1112]
  5575e4:	e3e02000 	mvn	r2, #0	; 0x0
  5575e8:	e3a01002 	mov	r1, #2	; 0x2
  5575ec:	e2844001 	add	r4, r4, #1	; 0x1
  5575f0:	e7930006 	ldr	r0, [r3, r6]
  5575f4:	ebfcafbd 	bl	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  5575f8:	e5952470 	ldr	r2, [r5, #1136]
  5575fc:	e1520004 	cmp	r2, r4
  557600:	caffffe5 	bgt	55759c <_ZN13ScriptManager17rewindToCineStartEv+0x58>
  557604:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  557608:	e3a0106d 	mov	r1, #109	; 0x6d
  55760c:	ebfcb1ad 	bl	483cc8 <_ZN6Script8rewindToEi>
  557610:	e5952470 	ldr	r2, [r5, #1136]
  557614:	eaffffdd 	b	557590 <_ZN13ScriptManager17rewindToCineStartEv+0x4c>
  557618:	0092ed08 	.word	0x0092ed08
  55761c:	0092f4e4 	.word	0x0092f4e4
  557620:	00931678 	.word	0x00931678
