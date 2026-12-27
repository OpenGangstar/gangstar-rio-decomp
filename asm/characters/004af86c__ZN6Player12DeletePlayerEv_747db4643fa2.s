/* _ZN6Player12DeletePlayerEv
 * Player::DeletePlayer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16794
 * Address: 0x004af86c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 16794
 * Status: analysis listing
 */

004af86c <_ZN6Player12DeletePlayerEv>:
  4af86c:	e59f303c 	ldr	r3, [pc, #60]	; 4af8b0 <_ZN6Player12DeletePlayerEv+0x44>
  4af870:	e92d4010 	push	{r4, lr}
  4af874:	e79f4003 	ldr	r4, [pc, r3]
  4af878:	e5943000 	ldr	r3, [r4]
  4af87c:	e3530000 	cmp	r3, #0	; 0x0
  4af880:	0a000005 	beq	4af89c <_ZN6Player12DeletePlayerEv+0x30>
  4af884:	e1a00003 	mov	r0, r3
  4af888:	e5933000 	ldr	r3, [r3]
  4af88c:	e1a0e00f 	mov	lr, pc
  4af890:	e593f020 	ldr	pc, [r3, #32]
  4af894:	e3a03000 	mov	r3, #0	; 0x0
  4af898:	e5843000 	str	r3, [r4]
  4af89c:	e59f3010 	ldr	r3, [pc, #16]	; 4af8b4 <_ZN6Player12DeletePlayerEv+0x48>
  4af8a0:	e3a02000 	mov	r2, #0	; 0x0
  4af8a4:	e79f3003 	ldr	r3, [pc, r3]
  4af8a8:	e5832000 	str	r2, [r3]
  4af8ac:	e8bd8010 	pop	{r4, pc}
  4af8b0:	009d9378 	.word	0x009d9378
  4af8b4:	009da20c 	.word	0x009da20c
