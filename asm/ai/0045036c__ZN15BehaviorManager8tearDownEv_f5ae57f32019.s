/* _ZN15BehaviorManager8tearDownEv
 * BehaviorManager::tearDown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5561
 * Address: 0x0045036c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager; source candidate from embedded path
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Alias symbol indices: 5561
 * Status: analysis listing
 */

0045036c <_ZN15BehaviorManager8tearDownEv>:
  45036c:	e92d4070 	push	{r4, r5, r6, lr}
  450370:	e59f4034 	ldr	r4, [pc, #52]	; 4503ac <_ZN15BehaviorManager8tearDownEv+0x40>
  450374:	e59f6034 	ldr	r6, [pc, #52]	; 4503b0 <_ZN15BehaviorManager8tearDownEv+0x44>
  450378:	e08f4004 	add	r4, pc, r4
  45037c:	e7943006 	ldr	r3, [r4, r6]
  450380:	e5935000 	ldr	r5, [r3]
  450384:	e3550000 	cmp	r5, #0	; 0x0
  450388:	0a000004 	beq	4503a0 <_ZN15BehaviorManager8tearDownEv+0x34>
  45038c:	e1a00005 	mov	r0, r5
  450390:	ebffffc6 	bl	4502b0 <_ZN15BehaviorManagerD1Ev>
  450394:	e1a00005 	mov	r0, r5
  450398:	ebfcf0b1 	bl	38c664 <_ZdlPv>
  45039c:	e7943006 	ldr	r3, [r4, r6]
  4503a0:	e3a02000 	mov	r2, #0	; 0x0
  4503a4:	e5832000 	str	r2, [r3]
  4503a8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4503ac:	00a3512c 	.word	0x00a3512c
  4503b0:	00003944 	.word	0x00003944
