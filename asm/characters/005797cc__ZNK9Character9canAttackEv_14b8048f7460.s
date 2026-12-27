/* _ZNK9Character9canAttackEv
 * Character::canAttack() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20373
 * Address: 0x005797cc  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 20373
 * Status: analysis listing
 */

005797cc <_ZNK9Character9canAttackEv>:
  5797cc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5797d0:	e5903778 	ldr	r3, [r0, #1912]
  5797d4:	e1a04000 	mov	r4, r0
  5797d8:	e3530000 	cmp	r3, #0	; 0x0
  5797dc:	0a000001 	beq	5797e8 <_ZNK9Character9canAttackEv+0x1c>
  5797e0:	e3a00000 	mov	r0, #0	; 0x0
  5797e4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5797e8:	ebffc024 	bl	569880 <_ZNK9Character9isInWaterEv>
  5797ec:	e3500000 	cmp	r0, #0	; 0x0
  5797f0:	1a000006 	bne	579810 <_ZNK9Character9canAttackEv+0x44>
  5797f4:	e5d43623 	ldrb	r3, [r4, #1571]
  5797f8:	e3530000 	cmp	r3, #0	; 0x0
  5797fc:	1a000003 	bne	579810 <_ZNK9Character9canAttackEv+0x44>
  579800:	e5d43624 	ldrb	r3, [r4, #1572]
  579804:	e3530000 	cmp	r3, #0	; 0x0
  579808:	03a00001 	moveq	r0, #1	; 0x1
  57980c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  579810:	e5943884 	ldr	r3, [r4, #2180]
  579814:	e3530000 	cmp	r3, #0	; 0x0
  579818:	0afffff0 	beq	5797e0 <_ZNK9Character9canAttackEv+0x14>
  57981c:	e30038b8 	movw	r3, #2232	; 0x8b8
  579820:	e3a05000 	mov	r5, #0	; 0x0
  579824:	e3a00000 	mov	r0, #0	; 0x0
  579828:	e18460d3 	ldrd	r6, [r4, r3]
  57982c:	e3a04c01 	mov	r4, #256	; 0x100
  579830:	e0062004 	and	r2, r6, r4
  579834:	e0073005 	and	r3, r7, r5
  579838:	e3520c01 	cmp	r2, #256	; 0x100
  57983c:	0a000001 	beq	579848 <_ZNK9Character9canAttackEv+0x7c>
  579840:	e6ef0070 	uxtb	r0, r0
  579844:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  579848:	e3530000 	cmp	r3, #0	; 0x0
  57984c:	03a00001 	moveq	r0, #1	; 0x1
  579850:	eafffffa 	b	579840 <_ZNK9Character9canAttackEv+0x74>
