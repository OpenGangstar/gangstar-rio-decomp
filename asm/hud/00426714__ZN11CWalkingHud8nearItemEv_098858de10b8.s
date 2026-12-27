/* _ZN11CWalkingHud8nearItemEv
 * CWalkingHud::nearItem()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2027
 * Address: 0x00426714  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2027
 * Status: analysis listing
 */

00426714 <_ZN11CWalkingHud8nearItemEv>:
  426714:	e92d40d0 	push	{r4, r6, r7, lr}
  426718:	e5903000 	ldr	r3, [r0]
  42671c:	e1a04000 	mov	r4, r0
  426720:	e1a0e00f 	mov	lr, pc
  426724:	e593f008 	ldr	pc, [r3, #8]
  426728:	e3500000 	cmp	r0, #0	; 0x0
  42672c:	0a000005 	beq	426748 <_ZN11CWalkingHud8nearItemEv+0x34>
  426730:	e5943010 	ldr	r3, [r4, #16]
  426734:	e593305c 	ldr	r3, [r3, #92]
  426738:	e1a00003 	mov	r0, r3
  42673c:	e5933000 	ldr	r3, [r3]
  426740:	e1a0e00f 	mov	lr, pc
  426744:	e593f014 	ldr	pc, [r3, #20]
  426748:	e1c460d8 	ldrd	r6, [r4, #8]
  42674c:	e3a00000 	mov	r0, #0	; 0x0
  426750:	e3a01010 	mov	r1, #16	; 0x10
  426754:	e1862000 	orr	r2, r6, r0
  426758:	e1873001 	orr	r3, r7, r1
  42675c:	e1c420f8 	strd	r2, [r4, #8]
  426760:	e8bd80d0 	pop	{r4, r6, r7, pc}
