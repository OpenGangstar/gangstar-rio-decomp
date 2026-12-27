/* _ZN11CWalkingHud11notNearItemEv
 * CWalkingHud::notNearItem()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5
 * Address: 0x00426784  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5
 * Status: analysis listing
 */

00426784 <_ZN11CWalkingHud11notNearItemEv>:
  426784:	e92d40d0 	push	{r4, r6, r7, lr}
  426788:	e5903010 	ldr	r3, [r0, #16]
  42678c:	e1a04000 	mov	r4, r0
  426790:	e593305c 	ldr	r3, [r3, #92]
  426794:	e1a00003 	mov	r0, r3
  426798:	e5933000 	ldr	r3, [r3]
  42679c:	e1a0e00f 	mov	lr, pc
  4267a0:	e593f010 	ldr	pc, [r3, #16]
  4267a4:	e1c460d8 	ldrd	r6, [r4, #8]
  4267a8:	e3e00000 	mvn	r0, #0	; 0x0
  4267ac:	e3e01010 	mvn	r1, #16	; 0x10
  4267b0:	e0062000 	and	r2, r6, r0
  4267b4:	e0073001 	and	r3, r7, r1
  4267b8:	e1c420f8 	strd	r2, [r4, #8]
  4267bc:	e8bd80d0 	pop	{r4, r6, r7, pc}
