/* _ZN11CWalkingHud15nearInteractionEv
 * CWalkingHud::nearInteraction()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31186
 * Address: 0x004267c0  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31186
 * Status: analysis listing
 */

004267c0 <_ZN11CWalkingHud15nearInteractionEv>:
  4267c0:	e92d40d0 	push	{r4, r6, r7, lr}
  4267c4:	e5903000 	ldr	r3, [r0]
  4267c8:	e1a04000 	mov	r4, r0
  4267cc:	e1a0e00f 	mov	lr, pc
  4267d0:	e593f008 	ldr	pc, [r3, #8]
  4267d4:	e3500000 	cmp	r0, #0	; 0x0
  4267d8:	0a000005 	beq	4267f4 <_ZN11CWalkingHud15nearInteractionEv+0x34>
  4267dc:	e5943010 	ldr	r3, [r4, #16]
  4267e0:	e59330c0 	ldr	r3, [r3, #192]
  4267e4:	e1a00003 	mov	r0, r3
  4267e8:	e5933000 	ldr	r3, [r3]
  4267ec:	e1a0e00f 	mov	lr, pc
  4267f0:	e593f014 	ldr	pc, [r3, #20]
  4267f4:	e1c460d8 	ldrd	r6, [r4, #8]
  4267f8:	e3a00000 	mov	r0, #0	; 0x0
  4267fc:	e3a01010 	mov	r1, #16	; 0x10
  426800:	e1862000 	orr	r2, r6, r0
  426804:	e1873001 	orr	r3, r7, r1
  426808:	e1c420f8 	strd	r2, [r4, #8]
  42680c:	e8bd80d0 	pop	{r4, r6, r7, pc}
