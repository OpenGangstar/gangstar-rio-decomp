/* _ZN11Persistence10WriteBlockERKNS_5BlockE
 * Persistence::WriteBlock(Persistence::Block const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34786
 * Address: 0x004524c8  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 34786
 * Status: analysis listing
 */

004524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>:
  4524c8:	e92d4070 	push	{r4, r5, r6, lr}
  4524cc:	e5903004 	ldr	r3, [r0, #4]
  4524d0:	e1a04000 	mov	r4, r0
  4524d4:	e1a05001 	mov	r5, r1
  4524d8:	e3530000 	cmp	r3, #0	; 0x0
  4524dc:	0a000002 	beq	4524ec <_ZN11Persistence10WriteBlockERKNS_5BlockE+0x24>
  4524e0:	e5d32004 	ldrb	r2, [r3, #4]
  4524e4:	e3520000 	cmp	r2, #0	; 0x0
  4524e8:	1a000001 	bne	4524f4 <_ZN11Persistence10WriteBlockERKNS_5BlockE+0x2c>
  4524ec:	e3a00000 	mov	r0, #0	; 0x0
  4524f0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4524f4:	e1a00003 	mov	r0, r3
  4524f8:	e5933000 	ldr	r3, [r3]
  4524fc:	e1a0e00f 	mov	lr, pc
  452500:	e593f018 	ldr	pc, [r3, #24]
  452504:	e5941004 	ldr	r1, [r4, #4]
  452508:	e5953000 	ldr	r3, [r5]
  45250c:	e1a06000 	mov	r6, r0
  452510:	e1a00005 	mov	r0, r5
  452514:	e1a0e00f 	mov	lr, pc
  452518:	e593f00c 	ldr	pc, [r3, #12]
  45251c:	e5943004 	ldr	r3, [r4, #4]
  452520:	e1a00003 	mov	r0, r3
  452524:	e5933000 	ldr	r3, [r3]
  452528:	e1a0e00f 	mov	lr, pc
  45252c:	e593f018 	ldr	pc, [r3, #24]
  452530:	e5953000 	ldr	r3, [r5]
  452534:	e1a04000 	mov	r4, r0
  452538:	e1a00005 	mov	r0, r5
  45253c:	e1a0e00f 	mov	lr, pc
  452540:	e593f010 	ldr	pc, [r3, #16]
  452544:	e0666004 	rsb	r6, r6, r4
  452548:	e1560000 	cmp	r6, r0
  45254c:	13a00000 	movne	r0, #0	; 0x0
  452550:	03a00001 	moveq	r0, #1	; 0x1
  452554:	e8bd8070 	pop	{r4, r5, r6, pc}
