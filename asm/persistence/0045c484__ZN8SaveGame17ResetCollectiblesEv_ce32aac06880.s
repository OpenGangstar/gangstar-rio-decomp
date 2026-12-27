/* _ZN8SaveGame17ResetCollectiblesEv
 * SaveGame::ResetCollectibles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33379
 * Address: 0x0045c484  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33379
 * Status: analysis listing
 */

0045c484 <_ZN8SaveGame17ResetCollectiblesEv>:
  45c484:	e59fc13c 	ldr	ip, [pc, #316]	; 45c5c8 <_ZN8SaveGame17ResetCollectiblesEv+0x144>
  45c488:	e59f313c 	ldr	r3, [pc, #316]	; 45c5cc <_ZN8SaveGame17ResetCollectiblesEv+0x148>
  45c48c:	e08fc00c 	add	ip, pc, ip
  45c490:	e92d0030 	push	{r4, r5}
  45c494:	e79c3003 	ldr	r3, [ip, r3]
  45c498:	e3a05001 	mov	r5, #1	; 0x1
  45c49c:	e1a01003 	mov	r1, r3
  45c4a0:	e893000c 	ldm	r3, {r2, r3}
  45c4a4:	ea000006 	b	45c4c4 <_ZN8SaveGame17ResetCollectiblesEv+0x40>
  45c4a8:	e5920000 	ldr	r0, [r2]
  45c4ac:	e353001f 	cmp	r3, #31	; 0x1f
  45c4b0:	e1800315 	orr	r0, r0, r5, lsl r3
  45c4b4:	e2833001 	add	r3, r3, #1	; 0x1
  45c4b8:	e5820000 	str	r0, [r2]
  45c4bc:	03a03000 	moveq	r3, #0	; 0x0
  45c4c0:	02822004 	addeq	r2, r2, #4	; 0x4
  45c4c4:	e5910008 	ldr	r0, [r1, #8]
  45c4c8:	e591400c 	ldr	r4, [r1, #12]
  45c4cc:	e1500002 	cmp	r0, r2
  45c4d0:	1afffff4 	bne	45c4a8 <_ZN8SaveGame17ResetCollectiblesEv+0x24>
  45c4d4:	e1540003 	cmp	r4, r3
  45c4d8:	1afffff2 	bne	45c4a8 <_ZN8SaveGame17ResetCollectiblesEv+0x24>
  45c4dc:	e59f30ec 	ldr	r3, [pc, #236]	; 45c5d0 <_ZN8SaveGame17ResetCollectiblesEv+0x14c>
  45c4e0:	e3a05001 	mov	r5, #1	; 0x1
  45c4e4:	e79c3003 	ldr	r3, [ip, r3]
  45c4e8:	e1a01003 	mov	r1, r3
  45c4ec:	e893000c 	ldm	r3, {r2, r3}
  45c4f0:	ea000006 	b	45c510 <_ZN8SaveGame17ResetCollectiblesEv+0x8c>
  45c4f4:	e5920000 	ldr	r0, [r2]
  45c4f8:	e353001f 	cmp	r3, #31	; 0x1f
  45c4fc:	e1800315 	orr	r0, r0, r5, lsl r3
  45c500:	e2833001 	add	r3, r3, #1	; 0x1
  45c504:	e5820000 	str	r0, [r2]
  45c508:	03a03000 	moveq	r3, #0	; 0x0
  45c50c:	02822004 	addeq	r2, r2, #4	; 0x4
  45c510:	e5910008 	ldr	r0, [r1, #8]
  45c514:	e591400c 	ldr	r4, [r1, #12]
  45c518:	e1500002 	cmp	r0, r2
  45c51c:	1afffff4 	bne	45c4f4 <_ZN8SaveGame17ResetCollectiblesEv+0x70>
  45c520:	e1540003 	cmp	r4, r3
  45c524:	1afffff2 	bne	45c4f4 <_ZN8SaveGame17ResetCollectiblesEv+0x70>
  45c528:	e59f30a4 	ldr	r3, [pc, #164]	; 45c5d4 <_ZN8SaveGame17ResetCollectiblesEv+0x150>
  45c52c:	e3a05001 	mov	r5, #1	; 0x1
  45c530:	e79c3003 	ldr	r3, [ip, r3]
  45c534:	e1a01003 	mov	r1, r3
  45c538:	e893000c 	ldm	r3, {r2, r3}
  45c53c:	ea000006 	b	45c55c <_ZN8SaveGame17ResetCollectiblesEv+0xd8>
  45c540:	e5920000 	ldr	r0, [r2]
  45c544:	e353001f 	cmp	r3, #31	; 0x1f
  45c548:	e1800315 	orr	r0, r0, r5, lsl r3
  45c54c:	e2833001 	add	r3, r3, #1	; 0x1
  45c550:	e5820000 	str	r0, [r2]
  45c554:	03a03000 	moveq	r3, #0	; 0x0
  45c558:	02822004 	addeq	r2, r2, #4	; 0x4
  45c55c:	e5910008 	ldr	r0, [r1, #8]
  45c560:	e591400c 	ldr	r4, [r1, #12]
  45c564:	e1500002 	cmp	r0, r2
  45c568:	1afffff4 	bne	45c540 <_ZN8SaveGame17ResetCollectiblesEv+0xbc>
  45c56c:	e1540003 	cmp	r4, r3
  45c570:	1afffff2 	bne	45c540 <_ZN8SaveGame17ResetCollectiblesEv+0xbc>
  45c574:	e59f305c 	ldr	r3, [pc, #92]	; 45c5d8 <_ZN8SaveGame17ResetCollectiblesEv+0x154>
  45c578:	e3a04001 	mov	r4, #1	; 0x1
  45c57c:	e79c3003 	ldr	r3, [ip, r3]
  45c580:	e1a01003 	mov	r1, r3
  45c584:	e893000c 	ldm	r3, {r2, r3}
  45c588:	ea000006 	b	45c5a8 <_ZN8SaveGame17ResetCollectiblesEv+0x124>
  45c58c:	e5920000 	ldr	r0, [r2]
  45c590:	e353001f 	cmp	r3, #31	; 0x1f
  45c594:	e1800314 	orr	r0, r0, r4, lsl r3
  45c598:	e2833001 	add	r3, r3, #1	; 0x1
  45c59c:	e5820000 	str	r0, [r2]
  45c5a0:	03a03000 	moveq	r3, #0	; 0x0
  45c5a4:	02822004 	addeq	r2, r2, #4	; 0x4
  45c5a8:	e5910008 	ldr	r0, [r1, #8]
  45c5ac:	e591c00c 	ldr	ip, [r1, #12]
  45c5b0:	e1500002 	cmp	r0, r2
  45c5b4:	1afffff4 	bne	45c58c <_ZN8SaveGame17ResetCollectiblesEv+0x108>
  45c5b8:	e15c0003 	cmp	ip, r3
  45c5bc:	1afffff2 	bne	45c58c <_ZN8SaveGame17ResetCollectiblesEv+0x108>
  45c5c0:	e8bd0030 	pop	{r4, r5}
  45c5c4:	e12fff1e 	bx	lr
  45c5c8:	00a29018 	.word	0x00a29018
  45c5cc:	000031f0 	.word	0x000031f0
  45c5d0:	00004440 	.word	0x00004440
  45c5d4:	00002920 	.word	0x00002920
  45c5d8:	00002208 	.word	0x00002208
