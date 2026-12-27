/* _ZN11LevelObject9OnDespawnEv
 * LevelObject::OnDespawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21540
 * Address: 0x003cb54c  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 21540
 * Status: analysis listing
 */

003cb54c <_ZN11LevelObject9OnDespawnEv>:
  3cb54c:	e92d4070 	push	{r4, r5, r6, lr}
  3cb550:	e59f4098 	ldr	r4, [pc, #152]	; 3cb5f0 <_ZN11LevelObject9OnDespawnEv+0xa4>
  3cb554:	e59f6098 	ldr	r6, [pc, #152]	; 3cb5f4 <_ZN11LevelObject9OnDespawnEv+0xa8>
  3cb558:	e1a05000 	mov	r5, r0
  3cb55c:	e08f4004 	add	r4, pc, r4
  3cb560:	e5902050 	ldr	r2, [r0, #80]
  3cb564:	e7943006 	ldr	r3, [r4, r6]
  3cb568:	e1a01302 	lsl	r1, r2, #6
  3cb56c:	e5933010 	ldr	r3, [r3, #16]
  3cb570:	e0412182 	sub	r2, r1, r2, lsl #3
  3cb574:	e0833002 	add	r3, r3, r2
  3cb578:	e5932028 	ldr	r2, [r3, #40]
  3cb57c:	e5933024 	ldr	r3, [r3, #36]
  3cb580:	e1530002 	cmp	r3, r2
  3cb584:	0a00000f 	beq	3cb5c8 <_ZN11LevelObject9OnDespawnEv+0x7c>
  3cb588:	e5933000 	ldr	r3, [r3]
  3cb58c:	e3530000 	cmp	r3, #0	; 0x0
  3cb590:	ba00000c 	blt	3cb5c8 <_ZN11LevelObject9OnDespawnEv+0x7c>
  3cb594:	e590304c 	ldr	r3, [r0, #76]
  3cb598:	e5d33020 	ldrb	r3, [r3, #32]
  3cb59c:	e3530000 	cmp	r3, #0	; 0x0
  3cb5a0:	1a000008 	bne	3cb5c8 <_ZN11LevelObject9OnDespawnEv+0x7c>
  3cb5a4:	e5903008 	ldr	r3, [r0, #8]
  3cb5a8:	e3c33020 	bic	r3, r3, #32	; 0x20
  3cb5ac:	e5803008 	str	r3, [r0, #8]
  3cb5b0:	ebfefd50 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3cb5b4:	e59000c8 	ldr	r0, [r0, #200]
  3cb5b8:	e3500000 	cmp	r0, #0	; 0x0
  3cb5bc:	0a000001 	beq	3cb5c8 <_ZN11LevelObject9OnDespawnEv+0x7c>
  3cb5c0:	e1a01005 	mov	r1, r5
  3cb5c4:	eb01a627 	bl	434e68 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  3cb5c8:	e7943006 	ldr	r3, [r4, r6]
  3cb5cc:	e5952008 	ldr	r2, [r5, #8]
  3cb5d0:	e3c22001 	bic	r2, r2, #1	; 0x1
  3cb5d4:	e5852008 	str	r2, [r5, #8]
  3cb5d8:	e5d330f0 	ldrb	r3, [r3, #240]
  3cb5dc:	e3530000 	cmp	r3, #0	; 0x0
  3cb5e0:	18bd8070 	popne	{r4, r5, r6, pc}
  3cb5e4:	e1a00005 	mov	r0, r5
  3cb5e8:	e8bd4070 	pop	{r4, r5, r6, lr}
  3cb5ec:	ea0009c7 	b	3cdd10 <_ZN11LevelObject26notifyLevelObjectOfDespawnEv>
  3cb5f0:	00ab9f48 	.word	0x00ab9f48
  3cb5f4:	00003600 	.word	0x00003600
