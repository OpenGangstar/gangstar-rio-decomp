/* _ZNK9Character9isDrivingEv
 * Character::isDriving() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4278
 * Address: 0x00560578  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 4278
 * Status: analysis listing
 */

00560578 <_ZNK9Character9isDrivingEv>:
  560578:	e30038b8 	movw	r3, #2232	; 0x8b8
  56057c:	e3a01000 	mov	r1, #0	; 0x0
  560580:	e92d00f0 	push	{r4, r5, r6, r7}
  560584:	e18040d3 	ldrd	r4, [r0, r3]
  560588:	e3a00c01 	mov	r0, #256	; 0x100
  56058c:	e0042000 	and	r2, r4, r0
  560590:	e0053001 	and	r3, r5, r1
  560594:	e3520c01 	cmp	r2, #256	; 0x100
  560598:	0a000002 	beq	5605a8 <_ZNK9Character9isDrivingEv+0x30>
  56059c:	e3a00000 	mov	r0, #0	; 0x0
  5605a0:	e8bd00f0 	pop	{r4, r5, r6, r7}
  5605a4:	e12fff1e 	bx	lr
  5605a8:	e3530000 	cmp	r3, #0	; 0x0
  5605ac:	1afffffa 	bne	56059c <_ZNK9Character9isDrivingEv+0x24>
  5605b0:	e3a06502 	mov	r6, #8388608	; 0x800000
  5605b4:	e3a07000 	mov	r7, #0	; 0x0
  5605b8:	e0042006 	and	r2, r4, r6
  5605bc:	e1a00003 	mov	r0, r3
  5605c0:	e3520502 	cmp	r2, #8388608	; 0x800000
  5605c4:	e0053007 	and	r3, r5, r7
  5605c8:	16ef0070 	uxtbne	r0, r0
  5605cc:	1afffff3 	bne	5605a0 <_ZNK9Character9isDrivingEv+0x28>
  5605d0:	e3530000 	cmp	r3, #0	; 0x0
  5605d4:	03a00001 	moveq	r0, #1	; 0x1
  5605d8:	e6ef0070 	uxtb	r0, r0
  5605dc:	eaffffef 	b	5605a0 <_ZNK9Character9isDrivingEv+0x28>
