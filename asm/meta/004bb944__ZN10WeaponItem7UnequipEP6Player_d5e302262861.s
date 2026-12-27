/* _ZN10WeaponItem7UnequipEP6Player
 * WeaponItem::Unequip(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6963
 * Address: 0x004bb944  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6963
 * Status: analysis listing
 */

004bb944 <_ZN10WeaponItem7UnequipEP6Player>:
  4bb944:	e1a02000 	mov	r2, r0
  4bb948:	e1a03001 	mov	r3, r1
  4bb94c:	e92d4010 	push	{r4, lr}
  4bb950:	e1a00001 	mov	r0, r1
  4bb954:	e3a01000 	mov	r1, #0	; 0x0
  4bb958:	e5c21012 	strb	r1, [r2, #18]
  4bb95c:	e3a01001 	mov	r1, #1	; 0x1
  4bb960:	e5933000 	ldr	r3, [r3]
  4bb964:	e1a0e00f 	mov	lr, pc
  4bb968:	e593f120 	ldr	pc, [r3, #288]
  4bb96c:	e8bd8010 	pop	{r4, pc}
