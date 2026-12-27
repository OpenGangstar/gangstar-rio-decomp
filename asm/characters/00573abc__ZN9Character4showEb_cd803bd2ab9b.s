/* _ZN9Character4showEb
 * Character::show(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24894
 * Address: 0x00573abc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 24894
 * Status: analysis listing
 */

00573abc <_ZN9Character4showEb>:
  573abc:	e30028b8 	movw	r2, #2232	; 0x8b8
  573ac0:	e3510000 	cmp	r1, #0	; 0x0
  573ac4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  573ac8:	e18080d2 	ldrd	r8, [r0, r2]
  573acc:	e3e06b01 	mvn	r6, #1024	; 0x400
  573ad0:	e3e07000 	mvn	r7, #0	; 0x0
  573ad4:	e0084006 	and	r4, r8, r6
  573ad8:	e0095007 	and	r5, r9, r7
  573adc:	e18040f2 	strd	r4, [r0, r2]
  573ae0:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  573ae4:	e5903000 	ldr	r3, [r0]
  573ae8:	e1a0e00f 	mov	lr, pc
  573aec:	e593f130 	ldr	pc, [r3, #304]
  573af0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
