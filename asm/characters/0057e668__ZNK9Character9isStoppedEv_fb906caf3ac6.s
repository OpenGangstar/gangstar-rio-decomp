/* _ZNK9Character9isStoppedEv
 * Character::isStopped() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11790
 * Address: 0x0057e668  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 11790
 * Status: analysis listing
 */

0057e668 <_ZNK9Character9isStoppedEv>:
  57e668:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  57e66c:	e5902884 	ldr	r2, [r0, #2180]
  57e670:	e3520000 	cmp	r2, #0	; 0x0
  57e674:	0a000013 	beq	57e6c8 <_ZNK9Character9isStoppedEv+0x60>
  57e678:	e30028b8 	movw	r2, #2232	; 0x8b8
  57e67c:	e3a08c01 	mov	r8, #256	; 0x100
  57e680:	e3a09000 	mov	r9, #0	; 0x0
  57e684:	e18040d2 	ldrd	r4, [r0, r2]
  57e688:	e0046008 	and	r6, r4, r8
  57e68c:	e0057009 	and	r7, r5, r9
  57e690:	e3560c01 	cmp	r6, #256	; 0x100
  57e694:	0a000002 	beq	57e6a4 <_ZNK9Character9isStoppedEv+0x3c>
  57e698:	e1e04004 	mvn	r4, r4
  57e69c:	e2040001 	and	r0, r4, #1	; 0x1
  57e6a0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  57e6a4:	e3570000 	cmp	r7, #0	; 0x0
  57e6a8:	1afffffa 	bne	57e698 <_ZNK9Character9isStoppedEv+0x30>
  57e6ac:	e5903000 	ldr	r3, [r0]
  57e6b0:	e1a0e00f 	mov	lr, pc
  57e6b4:	e593f140 	ldr	pc, [r3, #320]
  57e6b8:	e5903000 	ldr	r3, [r0]
  57e6bc:	e1a0e00f 	mov	lr, pc
  57e6c0:	e593f18c 	ldr	pc, [r3, #396]
  57e6c4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  57e6c8:	e30028b8 	movw	r2, #2232	; 0x8b8
  57e6cc:	e18040d2 	ldrd	r4, [r0, r2]
  57e6d0:	e1e04004 	mvn	r4, r4
  57e6d4:	e2040001 	and	r0, r4, #1	; 0x1
  57e6d8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
