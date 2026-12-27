/* _ZN11Persistence9PeekBlockERNS_5BlockE
 * Persistence::PeekBlock(Persistence::Block&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36064
 * Address: 0x00452558  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 36064
 * Status: analysis listing
 */

00452558 <_ZN11Persistence9PeekBlockERNS_5BlockE>:
  452558:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  45255c:	e5903004 	ldr	r3, [r0, #4]
  452560:	e1a07000 	mov	r7, r0
  452564:	e1a04001 	mov	r4, r1
  452568:	e3530000 	cmp	r3, #0	; 0x0
  45256c:	0a000002 	beq	45257c <_ZN11Persistence9PeekBlockERNS_5BlockE+0x24>
  452570:	e5d32004 	ldrb	r2, [r3, #4]
  452574:	e3520000 	cmp	r2, #0	; 0x0
  452578:	1a000001 	bne	452584 <_ZN11Persistence9PeekBlockERNS_5BlockE+0x2c>
  45257c:	e3a00000 	mov	r0, #0	; 0x0
  452580:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  452584:	e1a00003 	mov	r0, r3
  452588:	e5933000 	ldr	r3, [r3]
  45258c:	e1a0e00f 	mov	lr, pc
  452590:	e593f018 	ldr	pc, [r3, #24]
  452594:	e5971004 	ldr	r1, [r7, #4]
  452598:	e5943000 	ldr	r3, [r4]
  45259c:	e1a05000 	mov	r5, r0
  4525a0:	e1a00004 	mov	r0, r4
  4525a4:	e1a0e00f 	mov	lr, pc
  4525a8:	e593f008 	ldr	pc, [r3, #8]
  4525ac:	e5973004 	ldr	r3, [r7, #4]
  4525b0:	e1a00003 	mov	r0, r3
  4525b4:	e5933000 	ldr	r3, [r3]
  4525b8:	e1a0e00f 	mov	lr, pc
  4525bc:	e593f018 	ldr	pc, [r3, #24]
  4525c0:	e5973004 	ldr	r3, [r7, #4]
  4525c4:	e3a02001 	mov	r2, #1	; 0x1
  4525c8:	e0601005 	rsb	r1, r0, r5
  4525cc:	e1a06000 	mov	r6, r0
  4525d0:	e1a00003 	mov	r0, r3
  4525d4:	e5933000 	ldr	r3, [r3]
  4525d8:	e1a0e00f 	mov	lr, pc
  4525dc:	e593f014 	ldr	pc, [r3, #20]
  4525e0:	e1a00004 	mov	r0, r4
  4525e4:	e5943000 	ldr	r3, [r4]
  4525e8:	e0655006 	rsb	r5, r5, r6
  4525ec:	e1a0e00f 	mov	lr, pc
  4525f0:	e593f010 	ldr	pc, [r3, #16]
  4525f4:	e1500005 	cmp	r0, r5
  4525f8:	13a00000 	movne	r0, #0	; 0x0
  4525fc:	03a00001 	moveq	r0, #1	; 0x1
  452600:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
