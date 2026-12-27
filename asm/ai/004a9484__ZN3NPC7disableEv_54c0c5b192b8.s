/* _ZN3NPC7disableEv
 * NPC::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34023
 * Address: 0x004a9484  Size: 0x144
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34023
 * Status: analysis listing
 */

004a9484 <_ZN3NPC7disableEv>:
  4a9484:	e92d4070 	push	{r4, r5, r6, lr}
  4a9488:	e1a04000 	mov	r4, r0
  4a948c:	ebfc8b58 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4a9490:	e3500000 	cmp	r0, #0	; 0x0
  4a9494:	08bd8070 	popeq	{r4, r5, r6, pc}
  4a9498:	e5943b0c 	ldr	r3, [r4, #2828]
  4a949c:	e3130602 	tst	r3, #2097152	; 0x200000
  4a94a0:	1a00003a 	bne	4a9590 <_ZN3NPC7disableEv+0x10c>
  4a94a4:	e1a00004 	mov	r0, r4
  4a94a8:	eb031ea6 	bl	570f48 <_ZN9Character7disableEv>
  4a94ac:	e594000c 	ldr	r0, [r4, #12]
  4a94b0:	e3a01000 	mov	r1, #0	; 0x0
  4a94b4:	eb04d209 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  4a94b8:	e2505000 	subs	r5, r0, #0	; 0x0
  4a94bc:	0a000028 	beq	4a9564 <_ZN3NPC7disableEv+0xe0>
  4a94c0:	e3a06000 	mov	r6, #0	; 0x0
  4a94c4:	ea000005 	b	4a94e0 <_ZN3NPC7disableEv+0x5c>
  4a94c8:	e5953960 	ldr	r3, [r5, #2400]
  4a94cc:	e1540003 	cmp	r4, r3
  4a94d0:	05856960 	streq	r6, [r5, #2400]
  4a94d4:	e5955014 	ldr	r5, [r5, #20]
  4a94d8:	e3550000 	cmp	r5, #0	; 0x0
  4a94dc:	0a000020 	beq	4a9564 <_ZN3NPC7disableEv+0xe0>
  4a94e0:	e595304c 	ldr	r3, [r5, #76]
  4a94e4:	e5933010 	ldr	r3, [r3, #16]
  4a94e8:	e353000a 	cmp	r3, #10	; 0xa
  4a94ec:	0afffff5 	beq	4a94c8 <_ZN3NPC7disableEv+0x44>
  4a94f0:	e1a00005 	mov	r0, r5
  4a94f4:	ebfc8948 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  4a94f8:	e3500000 	cmp	r0, #0	; 0x0
  4a94fc:	0afffff4 	beq	4a94d4 <_ZN3NPC7disableEv+0x50>
  4a9500:	e595304c 	ldr	r3, [r5, #76]
  4a9504:	e5d33020 	ldrb	r3, [r3, #32]
  4a9508:	e3530000 	cmp	r3, #0	; 0x0
  4a950c:	0afffff0 	beq	4a94d4 <_ZN3NPC7disableEv+0x50>
  4a9510:	e59537d0 	ldr	r3, [r5, #2000]
  4a9514:	e3530000 	cmp	r3, #0	; 0x0
  4a9518:	d3a02000 	movle	r2, #0	; 0x0
  4a951c:	c59527dc 	ldrgt	r2, [r5, #2012]
  4a9520:	c5922000 	ldrgt	r2, [r2]
  4a9524:	e1540002 	cmp	r4, r2
  4a9528:	1affffe9 	bne	4a94d4 <_ZN3NPC7disableEv+0x50>
  4a952c:	e3530000 	cmp	r3, #0	; 0x0
  4a9530:	daffffe7 	ble	4a94d4 <_ZN3NPC7disableEv+0x50>
  4a9534:	e59537dc 	ldr	r3, [r5, #2012]
  4a9538:	e5932000 	ldr	r2, [r3]
  4a953c:	e1d223db 	ldrsb	r2, [r2, #59]
  4a9540:	e3720001 	cmn	r2, #1	; 0x1
  4a9544:	0a000002 	beq	4a9554 <_ZN3NPC7disableEv+0xd0>
  4a9548:	e1d513db 	ldrsb	r1, [r5, #59]
  4a954c:	e1510002 	cmp	r1, r2
  4a9550:	0a000015 	beq	4a95ac <_ZN3NPC7disableEv+0x128>
  4a9554:	e5836000 	str	r6, [r3]
  4a9558:	e5955014 	ldr	r5, [r5, #20]
  4a955c:	e3550000 	cmp	r5, #0	; 0x0
  4a9560:	1affffde 	bne	4a94e0 <_ZN3NPC7disableEv+0x5c>
  4a9564:	e59f3058 	ldr	r3, [pc, #88]	; 4a95c4 <_ZN3NPC7disableEv+0x140>
  4a9568:	e79f3003 	ldr	r3, [pc, r3]
  4a956c:	e5933000 	ldr	r3, [r3]
  4a9570:	e5932960 	ldr	r2, [r3, #2400]
  4a9574:	e1540002 	cmp	r4, r2
  4a9578:	18bd8070 	popne	{r4, r5, r6, pc}
  4a957c:	e3a02000 	mov	r2, #0	; 0x0
  4a9580:	e1a00003 	mov	r0, r3
  4a9584:	e5832960 	str	r2, [r3, #2400]
  4a9588:	e8bd4070 	pop	{r4, r5, r6, lr}
  4a958c:	ea00195d 	b	4afb08 <_ZN6Player12delockTargetEv>
  4a9590:	e3a01000 	mov	r1, #0	; 0x0
  4a9594:	e3a02001 	mov	r2, #1	; 0x1
  4a9598:	e1a00004 	mov	r0, r4
  4a959c:	eb000036 	bl	4a967c <_ZN3NPC10tagForKillEbb>
  4a95a0:	ebfb9d9e 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4a95a4:	eb02aeb0 	bl	55506c <_ZN13ScriptManager12taggedKilledEv>
  4a95a8:	eaffffbd 	b	4a94a4 <_ZN3NPC7disableEv+0x20>
  4a95ac:	e1a00005 	mov	r0, r5
  4a95b0:	e3e01000 	mvn	r1, #0	; 0x0
  4a95b4:	ebfc8811 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  4a95b8:	e59537dc 	ldr	r3, [r5, #2012]
  4a95bc:	e5836000 	str	r6, [r3]
  4a95c0:	eaffffe4 	b	4a9558 <_ZN3NPC7disableEv+0xd4>
  4a95c4:	009df684 	.word	0x009df684
