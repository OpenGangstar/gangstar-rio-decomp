/* _ZN12ParentMarker6enableEv
 * ParentMarker::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22810
 * Address: 0x004ac6e8  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParentMarker; source candidate from embedded path
 * Source file candidate: ParentMarker.cpp
 * Section: .text
 * Alias symbol indices: 22810
 * Status: analysis listing
 */

004ac6e8 <_ZN12ParentMarker6enableEv>:
  4ac6e8:	e92d4070 	push	{r4, r5, r6, lr}
  4ac6ec:	e1a05000 	mov	r5, r0
  4ac6f0:	ebfc7e53 	bl	3cc044 <_ZN11LevelObject6enableEv>
  4ac6f4:	e5953098 	ldr	r3, [r5, #152]
  4ac6f8:	e3530000 	cmp	r3, #0	; 0x0
  4ac6fc:	d8bd8070 	pople	{r4, r5, r6, pc}
  4ac700:	e59f3028 	ldr	r3, [pc, #40]	; 4ac730 <_ZN12ParentMarker6enableEv+0x48>
  4ac704:	e3a04000 	mov	r4, #0	; 0x0
  4ac708:	e79f6003 	ldr	r6, [pc, r3]
  4ac70c:	e5953094 	ldr	r3, [r5, #148]
  4ac710:	e1a00006 	mov	r0, r6
  4ac714:	e7931284 	ldr	r1, [r3, r4, lsl #5]
  4ac718:	e2844001 	add	r4, r4, #1	; 0x1
  4ac71c:	eb04ca1b 	bl	5def90 <_ZN17GameObjectManager6enableEP11LevelObject>
  4ac720:	e5953098 	ldr	r3, [r5, #152]
  4ac724:	e1530004 	cmp	r3, r4
  4ac728:	cafffff7 	bgt	4ac70c <_ZN12ParentMarker6enableEv+0x24>
  4ac72c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4ac730:	009dc39c 	.word	0x009dc39c
