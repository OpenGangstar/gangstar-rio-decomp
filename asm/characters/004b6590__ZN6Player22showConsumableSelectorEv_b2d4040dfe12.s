/* _ZN6Player22showConsumableSelectorEv
 * Player::showConsumableSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8936
 * Address: 0x004b6590  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 8936
 * Status: analysis listing
 */

004b6590 <_ZN6Player22showConsumableSelectorEv>:
  4b6590:	e92d00f0 	push	{r4, r5, r6, r7}
  4b6594:	e5903884 	ldr	r3, [r0, #2180]
  4b6598:	e3530000 	cmp	r3, #0	; 0x0
  4b659c:	03a00001 	moveq	r0, #1	; 0x1
  4b65a0:	0a00000a 	beq	4b65d0 <_ZN6Player22showConsumableSelectorEv+0x40>
  4b65a4:	e30028b8 	movw	r2, #2232	; 0x8b8
  4b65a8:	e3a04c01 	mov	r4, #256	; 0x100
  4b65ac:	e3a05000 	mov	r5, #0	; 0x0
  4b65b0:	e3a03000 	mov	r3, #0	; 0x0
  4b65b4:	e18060d2 	ldrd	r6, [r0, r2]
  4b65b8:	e0060004 	and	r0, r6, r4
  4b65bc:	e0071005 	and	r1, r7, r5
  4b65c0:	e3500c01 	cmp	r0, #256	; 0x100
  4b65c4:	0a000003 	beq	4b65d8 <_ZN6Player22showConsumableSelectorEv+0x48>
  4b65c8:	e3a03001 	mov	r3, #1	; 0x1
  4b65cc:	e6ef0073 	uxtb	r0, r3
  4b65d0:	e8bd00f0 	pop	{r4, r5, r6, r7}
  4b65d4:	e12fff1e 	bx	lr
  4b65d8:	e3510000 	cmp	r1, #0	; 0x0
  4b65dc:	13a03001 	movne	r3, #1	; 0x1
  4b65e0:	eafffff9 	b	4b65cc <_ZN6Player22showConsumableSelectorEv+0x3c>
